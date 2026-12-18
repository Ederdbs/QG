#' # Combinatorial selection {#sec-combinatorial}
#' 
# 10-combinatorial-selection -- standalone script of the chapter 10-combinatorial-selection.qmd
# Book: https://ederdbs.github.io/QG/10-combinatorial-selection.html
#
# Reproduces every analysis of the chapter, in order; the chapter text is kept
# as comments (#') so the script reads as the chapter does.
#
# Requirements: R >= 4.1 and the 'hybdiv' package (this repository's root):
#   install.packages('remotes'); remotes::install_github('Ederdbs/QG')
# It also calls 'knitr': install.packages(c('knitr'))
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
ctx <- simulate_data(book_cfg)
n_sel <- 60
null <- null_distribution(ctx, n_sel, B = 400, B_full = 60)
de <- read.csv(book_data("de_constraints.csv"))
bench <- read.csv(book_data("search_benchmark.csv"))
# The two scales of the benchmark of @sec-advanced, as the file records them.
bs <- unique(bench[, c("scale", "N", "L", "n_sel", "cap")])
rownames(bs) <- bs$scale
# One column of one method at one scale, ordered by seed, so that two methods can
# be differenced seed by seed.
bv <- function(scale, method, col = "index") {
  x <- bench[bench$scale == scale & bench$method == method, ]
  x[[col]][order(x$seed)]
}
bmean <- function(scale, method, col = "index") mean(bv(scale, method, col))
bpair <- function(scale, m1, m2) {          # paired difference over seeds
  d <- bv(scale, m1) - bv(scale, m2)
  c(d = mean(d), se = sd(d) / sqrt(length(d)), n = length(d))
}
# Limits of the cached run of de_constraints.csv, as @sec-choosing-search states
# them: the file records outcomes (loss_pct, Ne_parents, max_use, pool_imbalance),
# not the limits.
lim <- list(loss_pct = 0.5, ne_par = 50, k_max = 6, pool = 0.05)
# The three (NP, itermax) configurations of sel_de() run in @sec-combinatorial-budget:
# the chapter's own, one with itermax four times larger, and the printed defaults of
# sel_de() (read from its formals). The evaluation budget is nominal: NP x itermax.
# The five-budget frontier runs NP = 100, itermax = 180.
de_cfg <- data.frame(label = c("chapter", "4x chapter", "default"),
                     NP = c(120, 120, eval(formals(sel_de)[["NP"]])),
                     itermax = c(250, 1000, eval(formals(sel_de)[["itermax"]])))
de_cfg[["evaluations"]] <- de_cfg$NP * de_cfg$itermax
ev_front <- 100 * 180
ev <- function(x) format(x, big.mark = ",", scientific = FALSE)

#' 
#' @sec-ocs posed the problem -- choose $n$ of $N$ hybrids to maximise the mean index
#' $\bar u_S$ subject to $\alpha(S) \le \alpha_{\max}$ (@eq-ocs-problem) -- and
#' bounded it from above (@eq-ocs-bound). It left to this chapter the discrete side:
#' the decoder that turns a real-valued optimiser vector into $n$ distinct hybrids,
#' the per-line cap `max_use`, and the order in which to try methods. The chapter
#' builds the strategies from the two that need no optimiser (truncation, and
#' truncation under a per-line cap), through a greedy swept over an index weight, to
#' differential evolution (DE) [@storn1997], run through the R package `DEoptim` of
#' @mullen2011, and measures each at the book scale.
#' 
#' What it finds depends on the evaluation budget of the DE and on the number of
#' values of the greedy sweep it is compared with, and the introduction says so
#' rather than promise otherwise. Evaluations are counted nominally as the
#' population size `NP` times the number of generations `itermax`,
#' `NP` $\times$ `itermax`. The chapter runs `sel_de()` at
#' `r ev(de_cfg$evaluations[1])` evaluations (`NP` = `r de_cfg$NP[1]`, `itermax` =
#' `r de_cfg$itermax[1]`) and, for its five-budget frontier, at `r ev(ev_front)`
#' (`NP` = 100, `itermax` = 180); the printed defaults of `sel_de()` are
#' `NP` = `r de_cfg$NP[3]`, `itermax` = `r de_cfg$itermax[3]`, that is
#' `r ev(de_cfg$evaluations[3])`. At `r ev(ev_front)` evaluations, the only evaluation budget at which all five
#' diversity budgets were run, and with the default warm start, the mean of the DE's
#' index over repeated seeds is below the best feasible plan of a 60-value greedy
#' sweep at each of the five diversity budgets tried (@sec-combinatorial-frontier). At the 1% diversity budget, the only one run
#' at a larger evaluation budget, that order reverses against the 60-value sweep at
#' `r ev(de_cfg$evaluations[2])` and at `r ev(de_cfg$evaluations[3])` evaluations
#' (@sec-combinatorial-budget); the other four diversity budgets were not run above
#' `r ev(ev_front)`. The reversal is a property of the 60-value comparator: against
#' a sweep of 5,000 values the DE's mean is below at every budget run, and against a
#' sweep of 500 values it is below at the two smaller budgets and not distinguishable
#' from it at the printed default (the difference is a small fraction of the seed
#' standard deviation); the wall-clock of each sweep is reported beside that of the DE runs
#' (@sec-combinatorial-grid). The warm start is
#' worth a measured amount over a cold start at `r ev(de_cfg$evaluations[1])`
#' evaluations, the only budget at which a cold start was run, and the DE does
#' improve on a greedy plan when that plan is among its seeds
#' (@sec-combinatorial-warm; 1% budget, `r ev(de_cfg$evaluations[1])` evaluations).
#' That the DE takes the diversity budget as an argument is a convenience that these
#' measurements do not show to buy index over a dense sweep; @sec-combinatorial-strategy states
#' what the budgets and sweeps do and do not support, within the limits of these
#' measurements, which are one simulated dataset at the book scale.
#' 
#' The decision is a concrete one, and it is the last of a cycle in a
#' cross-pollinated crop. Two heterotic pools, A and B, hold $L_A$ and $L_B$
#' inbred (or doubled-haploid) lines. Every candidate is one cross
#' $A_a \times B_b$, so the candidate set is the factorial $N = L_A \times L_B$ --
#' in maize, the set of single crosses that could be made from the current elite
#' lines without introducing anything new. The $n$ you keep are the crosses that
#' go forward: into multi-location testing, into seed increase, and -- through
#' their parents -- into the next recycling cycle. Keeping too few distinct
#' parents is not a statistical inconvenience, it is a decision to narrow the pool
#' that the programme will breed from next.
#' 
#' **What has to be in hand before any line of this chapter runs** is the
#' three-object contract of @sec-simulating-crosses:
#' 
#' - `X`, the $N \times m$ hybrid marker matrix, coded $\{0, 0.5, 1\}$ as the
#'   average of the two homozygous parents;
#' - `f`, the $N \times N$ molecular coancestry of @caballero2002, values in
#'   $[0, 1]$, built from `X` and never from a centred genomic relationship matrix
#'   (@sec-why-not-g);
#' - `hybrids`, carrying each cross's parents and its predicted traits, from which
#'   `build_ctx()` forms the single index `ctx$index`, standardised to mean 0 and
#'   unit variance over the candidate set (@sec-simulating-crosses).
#' 
#' **Assumptions, declared once and not violated afterwards.** They restate those of
#' @sec-ocs-assumptions for the claims made here, in another order, with the
#' scale as a separate paragraph: "the index is the truth" is 2 here and 3 there, the
#' one-lens item is 3 here and 5 there, the no-dominance item is 5 here and 2 there, and
#' the causal panel (item 4 there) is part of item 1. Item 4 here, that $\alpha$ is
#' measured against a random subset of the same size, is not in the list of that
#' chapter; it is stated in @sec-baseline.
#' 
#' 1. Parent lines are homozygous (A2 of @sec-era-programme), so a hybrid's genotype
#'    is the mean of its parents and `X` takes only the three values above. The
#'    marker panel is the causal set (A5 of @sec-era-programme): the traits of
#'    @sec-sim-traits give every marker an effect, so wherever the index is selected
#'    on, the markers that the diversity metrics read are themselves under
#'    selection. Markers are not treated as neutral in this chapter.
#' 2. **The index is the truth.** Every index value below is `ctx$index`, computed
#'    from known marker effects, not a prediction. Nothing is re-predicted inside an
#'    optimiser, so the plans of this chapter are not evaluated against the error
#'    that a real index carries. @sec-choosing-error simulates one scenario of such
#'    error, correlated with relatedness; that scenario is not used here and is not
#'    a property the chapter relies on.
#' 3. **The constraint pins one lens.** $\theta$, $GD$ and $\alpha$ are the
#'    homozygosity lens; $F_{\text{drift}}$, anchored on the frozen frequencies
#'    `ctx$p0`, is not pinned by $\alpha$ (@sec-genomic-era). `ctx$p0` is the
#'    allele-frequency base of the candidate set, set once in `build_ctx()`.
#' 4. Diversity loss $\alpha$ is always measured against a random subset of *the
#'    same size* `n_sel` (@sec-baseline), never against the whole candidate set.
#' 5. **No dominance, an additive index** (A7 of @sec-era-programme). `ctx$index` is
#'    additive in the marker effects, so dominance is absent from the objective and
#'    from every metric, not contained in the index; a prediction of hybrid
#'    performance from real data would carry it (@sec-heterosis), and the plans here
#'    would then be judged on a different index. The between-pool term $GD_{BS}$ is
#'    monitored in this book and not a target (@tbl-keystone): a budget on $\alpha$
#'    acts on the total $GD_T$ and does not isolate the within-pool loss, and reading
#'    $GD_{BS}$ as the divergence term of heterosis needs flat dominance as well as
#'    inbred parents (@sec-keystone, @sec-heterosis-flat).
#' 
#' **Scale.** "Book scale" is 25 + 25 lines, 2000 markers, simulation seed 1,
#' $N =$ `r ctx$N`, $n =$ `r n_sel`, and is what every number below refers to unless
#' a sentence names another scale. Four other scales are named where they occur,
#' because the word "production" has been used for more than one of them: the
#' *benchmark book scale* and the *benchmark production scale* of
#' `search_benchmark.csv` (@sec-advanced; regenerated in this repository by
#' `book/scripts/regenerate.R search`), which the file records as
#' $N =$ `r bs["book", "N"]`, $L =$ `r bs["book", "L"]`, $n =$ `r bs["book", "n_sel"]`,
#' cap `r bs["book", "cap"]` and $N =$ `r format(bs["production", "N"], big.mark = ",")`,
#' $L =$ `r bs["production", "L"]`, $n =$ `r bs["production", "n_sel"]`,
#' cap `r bs["production", "cap"]`; the *cached-run scale* of `de_constraints.csv`,
#' $N =$ `r format(max(de$dim), big.mark = ",")` hybrids with $L = 120$ lines
#' (an external file, @sec-combinatorial-cached); and the *package production scale*,
#' 71 + 71 lines and $N =$ `r format(71^2, big.mark = ",")`, used only to count
#' dimensions. The benchmark book scale has this chapter's $N$, $L$ and $n$ but a
#' cap of `r bs["book", "cap"]`, where this chapter's capped truncation uses
#' `r ceiling(2 * n_sel / ctx$n_lines) + 1`.
#' 
#' **The per-line usage cap, defined once.** A line $a$ is *used* once by each
#' selected hybrid it parents, so the number of uses is $k_a$, with
#' $\sum_a k_a = 2n$ (@sec-notation). The cap, $k_{\max}$, is the largest $k_a$ a
#' plan may have: at most $k_{\max}$ of the $n$ selected hybrids may share a line as
#' a parent. It is a count of crosses, not of seeds or plants. The argument that
#' carries it is called `cap` in `sel_truncation_cap()` and `max_use` in
#' `sel_greedy()`, `make_fitness()`, `sel_de()` and `stage2_select()` (and in
#' `decode_lines()`, `make_fitness_fast()`, `sel_de_fast()`, `sel_local_search()`
#' and `ocs_round()` of @sec-advanced); it is one quantity under two argument names.
#' `max_use = NULL` is the default everywhere and means no cap; it reproduces the
#' behaviour before the cap existed bit for bit. `sel_truncation_cap()` has no
#' `NULL` and defaults to `ceiling(2 * n_sel / n_lines) + 1`, one above even use.
#' The realised value of a plan is `max_line_use()`, printed as `max_line`. In
#' `make_fitness()` the cap enters as the number of parent slots above $k_{\max}$,
#' summed over lines and divided by $2n$, added to the violation of $\alpha$ and
#' charged at the same penalty (`R/03_de_select.R`); in the greedy it is a
#' feasibility test on the move.
#' 
#' The instance this chapter runs on:
#' 
## -----------------------------------------------------------------------------
#| label: instance
fmt(c(candidates_N      = ctx$N,
      lines_A           = sum(ctx$pool == "A"),
      lines_B           = sum(ctx$pool == "B"),
      markers_m         = ctx$m,
      hybrids_kept      = n_sel,
      uses_per_line     = 2 * n_sel / ctx$n_lines,
      gd_ref            = null$gd_ref,
      gd_ref_sd         = null$gd_sd,
      alpha_trunc_pct   = 100 * alpha_loss(sel_truncation(ctx, n_sel), ctx, null$gd_ref)), 5)

#' 
#' Read it as a breeder would. `r n_sel` crosses are kept out of `r ctx$N`, which
#' is `r round(100 * n_sel / ctx$N, 1)`% of the factorial. The `r n_sel` crosses
#' consume $2n =$ `r 2 * n_sel` parent slots spread over `r ctx$n_lines` lines, so
#' a perfectly even plan would use each line `r 2 * n_sel / ctx$n_lines` times --
#' the scale against which any per-line cap has to be set. `gd_ref` is the gene
#' diversity of a random subset of exactly this size, with its resampling standard
#' deviation next to it. The last row is $\alpha_{\text{trunc}}$ (@sec-ocs), the
#' loss of the truncation plan: pure truncation loses
#' `r fmt(100 * alpha_loss(sel_truncation(ctx, n_sel), ctx, null$gd_ref), 2)`%
#' of `gd_ref`. A budget $\alpha_{\max} \ge \alpha_{\text{trunc}}$ constrains
#' nothing, because truncation, which maximises the index, already meets it; that
#' is the first thing to check and the subject of @sec-ocs.
#' 
#' ## Four baselines before any optimiser
#' 
#' Four families -- random, truncation, truncation under a per-line cap, and
#' greedy -- in six rows, because greedy is shown at three index weights.
#' 
## -----------------------------------------------------------------------------
#| label: baselines
set.seed(1)
sels <- list(
  random     = sel_random(ctx, n_sel),
  truncation = sel_truncation(ctx, n_sel),
  trunc_cap  = sel_truncation_cap(ctx, n_sel),
  greedy_div = sel_greedy(ctx, n_sel, w = 0),
  greedy_w1  = sel_greedy(ctx, n_sel, w = 1),
  greedy_w3  = sel_greedy(ctx, n_sel, w = 3)
)
fmt(t(sapply(sels, function(s) c(
  index      = mean_index(s, ctx),
  alpha_pct  = 100 * alpha_loss(s, ctx, null$gd_ref),
  Ns         = status_number(s, ctx),
  Ne_parents = ne_parents(s, ctx),
  max_line   = max_line_use(s, ctx)))), 3)

#' 
## -----------------------------------------------------------------------------
#| label: greedy-collapses
w_is_trunc <- c(w1 = setequal(sels[["greedy_w1"]], sels[["truncation"]]),
                w3 = setequal(sels[["greedy_w3"]], sels[["truncation"]]))
stopifnot(all(w_is_trunc))
w_is_trunc

#' 
#' Three of those six rows are the same plan. `greedy_w1` and `greedy_w3` return
#' *exactly* the truncation set (the chunk asserts it) -- same index, same
#' $\alpha$, same `max_line` -- because both index weights sit far above the
#' crossover measured in the `w-units` chunk below, where the merit term swamps the
#' coancestry term and the greedy argmax degenerates to the index ranking. Read them
#' as one row until that measurement has been made; it is the reason an
#' $\omega$ grid of round numbers is a trap.
#' 
#' Read the columns in this order, because each answers a different question and
#' three of them are routinely skipped:
#' 
#' 1. `index`, in standard deviations of the candidate set -- what the plan is
#'    worth.
#' 2. `alpha_pct`, the loss of gene diversity relative to a random subset of the
#'    same size -- what it costs, on the lens the constraint will pin. Negative
#'    means *more* diverse than random.
#' 3. `Ns`, the status number $N_s = 1/(2\theta)$ (@sec-ns). On the molecular
#'    coancestry $\mathbf{f}$ it lies in $[1/2, 1]$ and is a monotone rescaling of
#'    $\theta$, not a head count; unlike $\alpha$ it carries no reference to a
#'    random subset of the same size.
#' 4. `Ne_parents`, the effective number of parent lines, which is computed from
#'    counts alone and is the metric that catches "$\theta$ looks fine but twelve
#'    lines did all the work".
#' 5. `max_line`, the largest number of selected crosses sharing one parent, the
#'    realised $k_{\max}$ -- the operational number, because that line is a seed
#'    parent and has to be increased, maintained and, in a cytoplasmic male sterility (CMS) system, converted.
#' 
#' **Truncation** is the plan of maximum mean index: the optimum with no
#' constraint, and the reference for the budget ($\alpha_{\text{trunc}}$). It is what
#' every programme does by default, and the interesting question is not whether it
#' loses diversity but how *little* index a constrained plan has to give up
#' relative to it. It is not the $n$-subset of lowest diversity (@sec-ocs): a plan
#' confined to fewer lines loses more.
#' 
## -----------------------------------------------------------------------------
#| label: truncation-not-floor
# The top n crosses among those of the first three A lines (3 x 25 = 75 crosses).
a3 <- which(ctx$ped$a %in% 1:3)
s3 <- a3[order(ctx$index[a3], decreasing = TRUE)][seq_len(n_sel)]
a_trunc <- alpha_loss(sels[["truncation"]], ctx, null$gd_ref)
a_three <- alpha_loss(s3, ctx, null$gd_ref)
stopifnot(a_three > a_trunc)
fmt(100 * c(alpha_trunc_pct = a_trunc, alpha_three_A_lines_pct = a_three), 3)

#' 
#' Truncation's `max_line` here is `r max_line_use(sels$truncation, ctx)`:
#' one line parents that many of the `r n_sel` selected crosses, against
#' `r 2 * n_sel / ctx$n_lines` under even use. That is the concentration a cap is
#' meant to remove, and it is visible without any coancestry matrix. The plan
#' confined to three A lines loses `r fmt(100 * a_three, 2)`% against truncation's
#' `r fmt(100 * a_trunc, 2)`%, so truncation is not the floor on diversity; it is
#' the reference that a gain-maximising plan never needs to go beyond.
#' 
#' **Truncation with a per-line cap** is the cheap baseline that deserves more
#' attention than it gets. It needs no coancestry matrix at all -- only counting:
#' 
## -----------------------------------------------------------------------------
# the function body only: printing the object adds <bytecode> and <environment> lines
cat(deparse(sel_truncation_cap), sep = "\n")

#' 
#' The procedure, stated as a breeder would run it:
#' 
#' 1. Rank all `r ctx$N` candidate crosses by index, best first.
#' 2. Walk down the ranking. Admit a cross only if *both* its parents are still
#'    below the cap.
#' 3. Stop when `n_sel` crosses have been admitted, or when the ranking is
#'    exhausted -- in which case the returned vector is **shorter than `n_sel`**
#'    and the cap was infeasible for this set size.
#' 4. A cap $k_{\max}$ admits at most $L_A k_{\max}$ crosses through pool A and at
#'    most $L_B k_{\max}$ through pool B, so $n \le k_{\max}\min(L_A, L_B)$ is
#'    **necessary** for the walk to reach $n$: here `r n_sel` against
#'    `r min(sum(ctx$pool == "A"), sum(ctx$pool == "B")) * (ceiling(2 * n_sel / ctx$n_lines) + 1)`.
#'    It is not sufficient, because the walk is greedy and can exhaust the ranking
#'    while admissible slots remain on lines that no remaining cross uses together:
#' 
## -----------------------------------------------------------------------------
#| label: cap-feasibility
# Random complete factorials with L_A, L_B in 2..6 and cap in 1..4, at the
# boundary n = cap * min(L_A, L_B), where the necessary condition holds with
# equality; random index values; the package's own sel_truncation_cap().
set.seed(1)
n_draw <- 20000
short <- replicate(n_draw, {
  LA <- sample(2:6, 1); LB <- sample(2:6, 1); k <- sample(1:4, 1)
  fc <- list(index = rnorm(LA * LB), N = LA * LB, n_lines = LA + LB,
             ped = data.frame(a = rep(1:LA, LB), b = LA + rep(1:LB, each = LA)))
  length(sel_truncation_cap(fc, k * min(LA, LB), cap = k)) < k * min(LA, LB)
})
data.frame(draws = n_draw, walk_short = sum(short), share_short = round(mean(short), 4))

#' 
#' At the boundary the walk returned fewer than $n$ crosses in
#' `r fmt(100 * mean(short), 1)`% of `r format(n_draw, big.mark = ",")` random small
#' factorials, so the condition is not a guarantee. At this chapter's $n$ the
#' margin is wide (the `cap-diagnostics` chunk below reaches `n_sel`), which is why the walk succeeds
#' here; the check that works at any size is to `length()` the returned vector.
#' 
## -----------------------------------------------------------------------------
c(index_truncation = mean_index(sels$truncation, ctx),
  index_capped     = mean_index(sels$trunc_cap, ctx),
  index_retained_pct = 100 * mean_index(sels$trunc_cap, ctx) /
                             mean_index(sels$truncation, ctx),
  Ne_par_truncation = ne_parents(sels$truncation, ctx),
  Ne_par_capped     = ne_parents(sels$trunc_cap, ctx))

#' 
## -----------------------------------------------------------------------------
#| label: cap-diagnostics
cap <- ceiling(2 * n_sel / ctx$n_lines) + 1          # the function's default
ord <- order(ctx$index, decreasing = TRUE)
lines_used <- function(s) sum(tabulate(c(ctx$ped$a[s], ctx$ped$b[s]),
                                       ctx$n_lines) > 0)
c(cap                    = cap,
  reached_n_sel          = length(sels[["trunc_cap"]]) == n_sel,
  candidates_scanned     = max(match(sels[["trunc_cap"]], ord)),
  shared_with_truncation = length(intersect(sels[["truncation"]],
                                            sels[["trunc_cap"]])),
  lines_used_truncation  = lines_used(sels[["truncation"]]),
  lines_used_capped      = lines_used(sels[["trunc_cap"]]))

#' 
#' The default cap is `ceiling(2 * n_sel / ctx$n_lines) + 1`, one above even use,
#' which is `r ceiling(2 * n_sel / ctx$n_lines) + 1` here. Filling `r n_sel` slots
#' under it required scanning
#' `r max(match(sels[["trunc_cap"]], order(ctx$index, decreasing = TRUE)))` of the
#' `r ctx$N` ranked candidates, and only
#' `r length(intersect(sels[["truncation"]], sels[["trunc_cap"]]))` of the
#' resulting crosses are also in the truncation set: the cap does not trim the
#' top of the ranking, it reshuffles most of it. The last two rows count the same
#' reshuffling in lines rather than in crosses, and they are the reason
#' $N_{e,\text{par}}$ is not a line count: the capped plan touches
#' `r lines_used(sels[["trunc_cap"]])` distinct parent lines against truncation's
#' `r lines_used(sels[["truncation"]])`, out of `r ctx$n_lines` available -- to
#' within one line, the same set size -- while its effective number of parents is
#' `r fmt(ne_parents(sels[["trunc_cap"]], ctx), 1)` against
#' `r fmt(ne_parents(sels[["truncation"]], ctx), 1)`. What the cap changes is how
#' evenly the `r 2 * n_sel` parent slots are spread over the lines that are used,
#' not how many lines are used at all.
#' 
#' What that buys and what it costs, separately. The cap cuts the diversity loss
#' from `r fmt(100 * alpha_loss(sels$truncation, ctx, null$gd_ref), 2)`% to
#' `r fmt(100 * alpha_loss(sels$trunc_cap, ctx, null$gd_ref), 2)`% and raises the
#' effective number of parents from `r fmt(ne_parents(sels$truncation, ctx), 1)`
#' to `r fmt(ne_parents(sels$trunc_cap, ctx), 1)`, at
#' `r fmt(100 * mean_index(sels$trunc_cap, ctx) / mean_index(sels$truncation, ctx), 0)`%
#' of truncation's index. Whether that is a good trade is a programme decision,
#' not a statistical one -- but note that the capped plan is *feasible* at a 1%
#' budget while truncation is not, and it was found by counting alone.
#' 
#' Before reaching for an optimiser, run this. If a per-line cap already meets your
#' constraint at an acceptable index, you are done. The failure mode at this step
#' is silent: a returned vector shorter than `n_sel`, which every downstream
#' metric will happily evaluate on the wrong set size -- `length()` it.
#' 
#' ## Greedy, with incremental updates {#sec-combinatorial-greedy}
#' 
#' Adding hybrid $j$ to an existing set $S$ changes the submatrix total by
#' $2 \sum_{i \in S} f_{ij} + f_{jj}$; the code carries these sums for every
#' candidate at once, as the vector `s`. That makes each step $O(N)$ instead of $O(n^2)$, and the whole construction
#' affordable.
#' 
## -----------------------------------------------------------------------------
#| label: greedy-increment
S <- sel_greedy(ctx, n_sel = 10, w = 1)
j <- setdiff(seq_len(ctx$N), S)[1]
f <- ctx[["f"]]
recomputed  <- sum(f[c(S, j), c(S, j)])                 # O(n^2), from scratch
incremental <- sum(f[S, S]) + 2 * sum(f[S, j]) + f[j, j] # O(n), the update
stopifnot(isTRUE(all.equal(recomputed, incremental)))
c(recomputed = recomputed, incremental = incremental)

#' 
## -----------------------------------------------------------------------------
# the function body only: printing the object adds <bytecode> and <environment> lines
cat(deparse(sel_greedy), sep = "\n")

#' 
#' One step $k$, in the order the code performs it:
#' 
#' 1. `theta_new <- (total + 2 * s + d) / k^2` is the group coancestry the set
#'    *would* have, for every candidate at once, with `total` the current
#'    submatrix sum, `s` the running vector of coancestry sums against the chosen
#'    set and `d = diag(f)`. The normaliser is $k^2$, the size after the addition.
#' 2. `score <- w * ctx$index - theta_new` -- merit against relatedness.
#' 3. Candidates already chosen are set to `-Inf`; with `max_use` set, so is every
#'    hybrid of a line that has reached its cap. The cap is therefore a
#'    **feasibility test on the move**, never a penalty on the result -- the
#'    partition-matroid treatment of @sec-advanced.
#' 4. The argmax is taken, `total` and `s` are updated in $O(N)$, and the parent
#'    counts incremented.
#' 5. If no finite score remains, the loop exits early and the returned vector is
#'    short -- the same check as for the capped truncation.
#' 
#' The score is $\omega\,u_i - \theta_{\text{new}}$, where $\omega \ge 0$ is the
#' index weight of @sec-notation and `w` is its argument name in the code (it is not
#' the line-usage vector $\mathbf{w}$ of @sec-collapse). At $\omega = 0$ the greedy
#' returns the most diverse plan it can build -- a heuristic, with no certificate
#' that it is the minimum of $\theta$ over all $n$-subsets -- at near-zero gain. As
#' $\omega \to \infty$ it converges to truncation. Sweeping $\omega$ traces a
#' frontier -- but **only if the grid is in the right units**, and that is the trap
#' at this step.
#' 
#' $\omega$ is an exchange rate. Under the score $\omega\,u_i - \theta_{\text{new}}$
#' two candidates are indifferent when $\omega\,\Delta u = \Delta\theta$, so
#' $\omega = \Delta\theta / \Delta u$, in units of group coancestry per index
#' standard deviation: the greedy argmax accepts, for one standard deviation of
#' index, a rise of $\theta$ of up to $\omega$. The multiplier $\lambda$ of
#' @eq-ocs-bound, in $V(\lambda) = \max\,\mathbf{c}'\mathbf{u} -
#' \lambda\,\mathbf{c}'\mathbf{f}\mathbf{c}$, has the reciprocal dimension, index
#' units per unit of $\theta$; how the numerical values of the two relate is not
#' examined here. The two quantities $\omega$ converts between differ by four
#' orders of magnitude, and that ratio is measurable before any sweep is run:
#' 
## -----------------------------------------------------------------------------
#| label: w-units
S30 <- sel_greedy(ctx, 30, w = 0)
theta_if_added <- (sum(f[S30, S30]) + 2 * colSums(f[S30, ]) + diag(f)) / 31^2
w_crossover <- diff(range(theta_if_added)) / diff(range(ctx$index))
c(index_spread = diff(range(ctx$index)),
  theta_spread = diff(range(theta_if_added)),
  w_crossover  = w_crossover)

#' 
#' `w_crossover` is the weight at which the two terms of the score have equal
#' range, measured at the 31st pick of the $\omega = 0$ plan (`S30`), not at the
#' $n = 60$ problem: it is a scale for the sweep and not a threshold, and the sweep
#' below measures where the plans actually change relative to it. It is not the
#' first weight at which the greedy returns truncation, which @sec-era-programme
#' calls `w_cross` on a half-decade grid; that quantity is `flat_from` below, which lies
#' well above `w_crossover` (the `window-ends` chunk). This chapter sweeps two grids, defined below;
#' the book uses others (the half-decade grid of @sec-era-programme, the 30-value
#' grid of @sec-choosing-redundancy), and the best feasible greedy plan depends on
#' which is used.
#' 
## -----------------------------------------------------------------------------
#| label: greedy-grids
alphas    <- c(0, 0.0025, 0.005, 0.01, 0.02)    # the five budgets of the frontier
alpha_max <- 0.01
grid_bench <- c(0, 10^seq(-5, 1, length.out = 19))  # book/scripts/regenerate.R, @sec-advanced
grid_fine  <- 10^seq(-6, -1, length.out = 60)       # the grid of @sec-ocs
sweep <- function(ws) {
  plans <- lapply(ws, function(w) sel_greedy(ctx, n_sel, w = w))
  list(w = ws, plans = plans,
       alpha = vapply(plans, alpha_loss, numeric(1), ctx = ctx, gd_ref = null$gd_ref),
       index = vapply(plans, mean_index, numeric(1), ctx = ctx))
}
gb <- sweep(grid_bench)
gf <- sweep(grid_fine)
# the best plan of a sweep whose own alpha is within a budget
best_within <- function(g, a) {
  ok <- which(g$alpha <= a)
  ok[which.max(g$index[ok])]
}
summ <- function(g) {
  is_tr <- vapply(g$plans, setequal, logical(1), sels[["truncation"]])
  a_in  <- sort(unique(c(0, g$alpha[g$alpha > 0 & g$alpha < a_trunc], a_trunc)))
  c(values = length(g$w),
    distinct_plans = sum(!duplicated(round(cbind(g$alpha, g$index), 8))),
    return_truncation = sum(is_tr),
    flat_from = min(g$w[is_tr]),
    from_x_crossover = min(g$w[g$w > 0]) / w_crossover,
    to_x_crossover = max(g$w) / w_crossover,
    largest_alpha_interval_pct = 100 * max(diff(a_in)))
}
grid_summary <- rbind(benchmark_20 = summ(gb), fine_60 = summ(gf))
fmt(grid_summary, 4)
stopifnot(all(0.25 > grid_summary[, "flat_from"]))   # a round-number grid: all truncation

#' 
#' The benchmark grid is 0 and 19 values log-spaced from $10^{-5}$ to 10; it is the
#' grid of the benchmark of @sec-advanced and of @sec-choosing, so those chapters
#' report this greedy. It runs from `r fmt(grid_summary["benchmark_20", "from_x_crossover"], 2)`
#' to `r format(round(grid_summary["benchmark_20", "to_x_crossover"]), big.mark = ",")` times
#' `w_crossover`: it starts *below* the crossover, by a factor of
#' `r fmt(1 / grid_summary["benchmark_20", "from_x_crossover"], 1)`, and lies almost wholly above it. The grid of @sec-ocs is 60 values log-spaced from
#' $10^{-6}$ to $10^{-1}$, which runs from
#' `r fmt(grid_summary["fine_60", "from_x_crossover"], 3)` to
#' `r format(round(grid_summary["fine_60", "to_x_crossover"]), big.mark = ",")` times the crossover. The
#' plan is the truncation plan from
#' $\omega =$ `r fmt(grid_summary["benchmark_20", "flat_from"], 4)` upward on the
#' benchmark grid and from `r fmt(grid_summary["fine_60", "flat_from"], 4)` upward on
#' the fine one; on the benchmark grid that is
#' `r fmt(log10(grid_summary["benchmark_20", "flat_from"] / w_crossover), 1)` decades
#' above `w_crossover`. Three further grids, swept in the `round-grids` chunk, are
#' compared with these two in @tbl-combinatorial-grids.
#' 
## -----------------------------------------------------------------------------
#| label: round-grids
# The round-number grid and the seed grid of sel_de(), swept like the other two.
grid_round     <- c(0.25, 0.5, 1, 2, 4, 8, 16, 30)
grid_round_120 <- seq(0.25, 30, by = 0.25)
seed_w         <- c(0, 0.25, 0.5, 1, 2, 4, 8, 16)         # the grid sel_de() hard-codes
stopifnot(grepl("c(0, 0.25, 0.5, 1, 2, 4, 8, 16)",
                paste(deparse(body(sel_de)), collapse = " "), fixed = TRUE))
g_round <- sweep(grid_round); g_round120 <- sweep(grid_round_120); g_seed <- sweep(seed_w)
grids_all <- list(`round, 8 values` = g_round, `round, 120 values` = g_round120,
                  `sel_de() seeds` = g_seed, `benchmark grid` = gb, `fine grid` = gf)
grid_cmp <- do.call(rbind, lapply(grids_all, function(g) {
  s <- summ(g); ok <- g$alpha <= alpha_max
  data.frame(values = s[["values"]], `distinct plans` = s[["distinct_plans"]],
             truncation = s[["return_truncation"]], feasible = sum(ok),
             `best feasible index` = if (any(ok)) max(g$index[ok]) else NA_real_,
             check.names = FALSE)
}))
i_best <- function(g) g$index[best_within(g, alpha_max)]
stopifnot(all(g_round$alpha > max(alphas)), all(g_round120$alpha > max(alphas)),
          grid_cmp[c("round, 8 values", "round, 120 values"), "distinct plans"] == 1,
          grid_cmp["sel_de() seeds", "distinct plans"] == 2,
          grid_cmp["sel_de() seeds", "feasible"] == 1)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-grids
#| echo: false
#| tbl-cap: "Five omega grids swept with `sel_greedy()`, book scale, $n$ = 60, 1% budget. Columns: the grid; its number of values; the number of distinct plans (distinct pairs of index and $\\alpha$, to 8 decimals); the number of values that return the truncation plan; the number of plans whose own $\\alpha$ is within 1%; the best index among those (NA: none). The two round-number grids are $\\{0.25, 0.5, 1, 2, 4, 8, 16, 30\\}$ and `seq(0.25, 30, by = 0.25)`; the grid of `sel_de()` is its hard-coded seed grid."
knitr::kable(fmt(grid_cmp, 4), row.names = TRUE)

#' 
#' Two further grids matter for what follows, and they are not the same grid
#' (@tbl-combinatorial-grids). A grid of round numbers, $\{0.25, 0.5, 1, 2, 4, 8, 16,
#' 30\}$ (the 120 values of `seq(0.25, 30, by = 0.25)` give the same), lies entirely
#' above the weight from which the plan is truncation (`flat_from`, on both grids):
#' `r grid_cmp["round, 8 values", "truncation"]` of its
#' `r grid_cmp["round, 8 values", "values"]` values return the truncation plan, so it
#' has `r grid_cmp["round, 8 values", "distinct plans"]` distinct plan, and none of its
#' plans is feasible at any of the five budgets, because
#' $\alpha_{\text{trunc}} =$ `r fmt(100 * a_trunc, 2)`% exceeds the largest of them,
#' `r 100 * max(alphas)`%. The seed grid that `sel_de()` hard-codes for its warm start,
#' $\{0, 0.25, 0.5, 1, 2, 4, 8, 16\}$, is a different set: it contains $\omega = 0$,
#' so it has `r grid_cmp["sel_de() seeds", "distinct plans"]` distinct plans (truncation
#' `r grid_cmp["sel_de() seeds", "truncation"]` times and the $\omega = 0$ plan once),
#' and the only plan of it that is feasible at the 1% budget is the $\omega = 0$ plan,
#' at index `r fmt(i_best(g_seed), 3)`. The best feasible plan at that budget is
#' `r fmt(i_best(gb), 3)` on the benchmark grid and `r fmt(i_best(gf), 3)` on the fine
#' grid, `r fmt(i_best(gb) - i_best(g_seed), 2)` and
#' `r fmt(i_best(gf) - i_best(g_seed), 2)` index standard deviations above the plan of
#' the seed grid. That difference is of a sweep over the seed grid, at the 1% budget,
#' on this dataset; it is not a statement about greedy, and no ratio of the index is
#' quoted because the index has no natural zero. @fig-combinatorial-greedy-frontier plots
#' the plans of the benchmark and fine sweeps against their $\alpha$.
#' 
## -----------------------------------------------------------------------------
#| label: fig-combinatorial-greedy-frontier
#| fig-cap: "The greedy frontier at book scale (25 + 25 lines, 2000 markers, n = 60, N = 625, simulation seed 1): mean index against gene diversity loss alpha. Triangles: the 20 plans of the benchmark grid of omega; dots: the 60 plans of the finer grid of the optimal-contributions chapter. omega = 0 is the most diverse plan the greedy builds; large omega converges to truncation (cross). Dotted vertical line: alpha = 0. The points are not joined, because no plan exists between two grid values."
#| fig-alt: "Mean index against diversity loss: two clouds of greedy plans from two omega grids, rising from the maximum-diversity plan at the left to truncation at the right."
plot(NA, xlim = 100 * range(c(gb$alpha, gf$alpha)),
     ylim = range(c(gb$index, gf$index)),
     xlab = "gene diversity loss, alpha (%)", ylab = "mean index (s.d.)")
grid()                                   # first, so that it does not cover the reference line
abline(v = 0, lty = 3)
points(gf$alpha * 100, gf$index, pch = 19, cex = 0.6, col = "#1f5f8b")
points(gb$alpha * 100, gb$index, pch = 2, cex = 1.1, col = "#d98e04")
points(a_trunc * 100, mean_index(sels$truncation, ctx), pch = 4, cex = 1.5, col = "#b2182b")
# the label sits below-left of the cross: at the cross itself it overprints the cloud of plans
text(a_trunc * 100, mean_index(sels$truncation, ctx) - 0.1, "truncation", pos = 2, cex = 0.75)
legend("bottomright", c("benchmark grid (20)", "fine grid (60)"),
       pch = c(2, 19), col = c("#d98e04", "#1f5f8b"), bty = "n", cex = 0.8)

#' 
## -----------------------------------------------------------------------------
#| label: window-ends
# Where the sweep leaves the omega = 0 plan and where it reaches truncation, in units
# of w_crossover. "Same as omega = 0" means the same index and alpha to 1e-9; the sets
# of hybrids may still differ, and usage_same checks that the line usage then agrees.
usage <- function(s) tabulate(c(ctx$ped$a[s], ctx$ped$b[s]), ctx$n_lines)
w0 <- sels[["greedy_div"]]
a0 <- alpha_loss(w0, ctx, null$gd_ref); i0 <- mean_index(w0, ctx)
ends <- function(g) {
  lo   <- which(g$w < w_crossover)
  at0  <- abs(g$index - i0) < 1e-9 & abs(g$alpha - a0) < 1e-9
  set0 <- vapply(g$plans, setequal, logical(1), w0)
  use0 <- vapply(g$plans, function(s) all(usage(s) == usage(w0)), logical(1))
  tr   <- vapply(g$plans, setequal, logical(1), sels[["truncation"]])
  c(below_crossover = length(lo),
    distinct_below = length(unique(lapply(g$plans[lo], sort))),
    same_set_as_w0 = sum(set0[lo]),
    same_index_alpha_as_w0 = sum(at0[lo]),
    same_usage_as_w0 = sum(use0[lo]),
    index_below_min = min(g$index[lo]), index_below_max = max(g$index[lo]),
    first_rise_x_crossover = min(g$w[g$w > 0 & !at0]) / w_crossover,
    index_at_first_rise = g$index[which(g$w == min(g$w[g$w > 0 & !at0]))],
    truncation_from_x_crossover = min(g$w[tr]) / w_crossover,
    neither_w0_nor_truncation = sum(!at0 & !tr))
}
window_ends <- rbind(benchmark_20 = ends(gb), fine_60 = ends(gf))
fmt(t(window_ends), 4)
# the claims of the text that follows
stopifnot(all(window_ends[, "same_index_alpha_as_w0"] ==
                window_ends[, "same_usage_as_w0"]),
          window_ends["benchmark_20", "distinct_below"] == window_ends["benchmark_20", "below_crossover"],
          window_ends["benchmark_20", "same_index_alpha_as_w0"] == 1,
          window_ends["fine_60", "same_set_as_w0"] == 0,
          window_ends["fine_60", "first_rise_x_crossover"] < 0.1,       # > 1 decade below
          window_ends["fine_60", "truncation_from_x_crossover"] > 10,   # > 1 decade above
          window_ends["benchmark_20", "truncation_from_x_crossover"] > 10,
          window_ends["fine_60", "same_index_alpha_as_w0"] < window_ends["fine_60", "below_crossover"])

#' 
#' Two readings, and the second is the argument for everything that follows.
#' First, the plan is not constant below the crossover and the frontier does not
#' begin at it. *Result* (the `window-ends` chunk). On the benchmark grid
#' `r window_ends["benchmark_20", "below_crossover"]` of the
#' `r grid_summary["benchmark_20", "values"]` values lie below `w_crossover`
#' ($\omega = 0$ and `r window_ends["benchmark_20", "below_crossover"] - 1` positive values, up to
#' `r fmt(max(gb$w[gb$w < w_crossover]) / w_crossover, 2)` times it); they return
#' `r window_ends["benchmark_20", "distinct_below"]` distinct plans, with mean index
#' from `r fmt(window_ends["benchmark_20", "index_below_min"], 3)` to
#' `r fmt(window_ends["benchmark_20", "index_below_max"], 3)`, so only the
#' $\omega = 0$ value returns the $\omega = 0$ plan. On the fine grid
#' `r window_ends["fine_60", "below_crossover"]` of the
#' `r grid_summary["fine_60", "values"]` values lie below it, from
#' `r fmt(grid_summary["fine_60", "from_x_crossover"], 3)` times `w_crossover`; the
#' lowest `r window_ends["fine_60", "same_index_alpha_as_w0"]` return plans with the
#' index and $\alpha$ of the $\omega = 0$ plan, to $10^{-9}$ (they are not the same
#' set of hybrids -- none of the `r window_ends["fine_60", "below_crossover"]` is -- but
#' they have the same line usage), and from
#' `r fmt(window_ends["fine_60", "first_rise_x_crossover"], 3)` times `w_crossover`
#' the index rises (`r fmt(window_ends["fine_60", "index_at_first_rise"], 3)` there,
#' `r fmt(max(gf$index[gf$w < w_crossover]), 3)` at the highest value below the
#' crossover). At the upper end the plan is truncation from
#' $\omega =$ `r fmt(grid_summary["benchmark_20", "flat_from"], 4)` on the benchmark grid
#' and from `r fmt(grid_summary["fine_60", "flat_from"], 4)` on the fine one:
#' `r fmt(window_ends["benchmark_20", "truncation_from_x_crossover"], 0)` and
#' `r fmt(window_ends["fine_60", "truncation_from_x_crossover"], 0)` times
#' `w_crossover`. `r grid_summary["benchmark_20", "return_truncation"]` of the
#' `r grid_summary["benchmark_20", "values"]` benchmark values and
#' `r grid_summary["fine_60", "return_truncation"]` of the
#' `r grid_summary["fine_60", "values"]` fine values return truncation; the benchmark
#' grid has `r grid_summary["benchmark_20", "distinct_plans"]` distinct plans, and
#' `r window_ends["benchmark_20", "neither_w0_nor_truncation"]` of its values return
#' neither the $\omega = 0$ plan nor truncation: these are the plans of the
#' frontier. *Interpretation, and what limits it.* The transition from the
#' $\omega = 0$ plan to truncation spans about
#' `r fmt(log10(window_ends["fine_60", "truncation_from_x_crossover"] / window_ends["fine_60", "first_rise_x_crossover"]), 1)`
#' decades on the fine grid, from
#' `r fmt(window_ends["fine_60", "first_rise_x_crossover"], 3)` to
#' `r fmt(window_ends["fine_60", "truncation_from_x_crossover"], 0)` times `w_crossover`:
#' neither end is within an order of magnitude of it, so `w_crossover` is a scale
#' inside the range and not a locator of either edge (it is measured at one pick of
#' one plan, above). The lowest end is resolved only to the spacing of the fine grid,
#' and the benchmark grid, which has no value between $\omega = 0$ and
#' `r fmt(min(gb$w[gb$w > 0]) / w_crossover, 2)` times `w_crossover`, does not
#' resolve it at all. Second, the sweep is parameterised by
#' $\omega$ and *the breeder's constraint is not*. Within $[0, \alpha_{\text{trunc}}]$
#' the largest interval of $\alpha$ with no plan of the sweep in it is
#' `r fmt(grid_summary["benchmark_20", "largest_alpha_interval_pct"], 2)` percentage
#' points on the benchmark grid and
#' `r fmt(grid_summary["fine_60", "largest_alpha_interval_pct"], 2)` on the fine one; a
#' budget falling inside such an interval cannot be requested of a greedy sweep at
#' all, only stumbled upon, and the best feasible plan for it is the one at the
#' interval's lower end. A finer grid shrinks the intervals, it does not remove them.
#' An optimiser parameterised by $\alpha_{\max}$ can be asked for the budget
#' directly.
#' 
#' Greedy plans also seed the initial population of the differential evolution;
#' what that is worth is measured in @sec-combinatorial-warm.
#' 
#' ## The encoding problem
#' 
#' Differential evolution searches a box of real numbers, and an encoding turns a
#' point of the box into a set of $n$ distinct hybrids. Three encodings appear in
#' this book, and they differ in dimension and in what a coordinate means:
#' 
#' 1. **$n$ keys** (`decode()`): $n$ coordinates, each naming a candidate by its
#'    integer part. This is what `sel_de()` searches; the dimension is $n =$
#'    `r n_sel` here.
#' 2. **$N$ keys** (`decode_rank()`): one random key per candidate, the $n$ smallest
#'    keys selected; the dimension is $N$, which is `r ctx$N` here, `r format(max(de$dim), big.mark = ",")`
#'    in the cached run (@sec-combinatorial-cached) and `r format(71^2, big.mark = ",")` at the package
#'    production scale. A 0/1 vector of length $N$ has the same dimension; the
#'    package implements the key form and I did not test the 0/1 form.
#' 3. **$L$ line weights** (`decode_lines()`): one weight per line, dimension $L$.
#' 
#' The package searches $n$ coordinates, not $N$, because the dimension of the
#' $N$-key search grows with the candidate set. Whether that makes the $N$-key
#' search *infeasible*, or only under-powered at a given budget, is not settled by
#' anything in the book: the only measurement of the $N$-key encoding is the cached
#' external run of @sec-combinatorial-cached, at one budget, and its limits are stated with it.
#' 
## -----------------------------------------------------------------------------
# the function body only: printing the object adds <bytecode> and <environment> lines
cat(deparse(decode), sep = "\n")

#' 
#' The decode of the first encoding, step by step:
#' 
#' 1. `as.integer(par)` truncates each coordinate toward zero, so the real
#'    interval $[i, i+1)$ maps to candidate $i$. `sel_de()` searches the box
#'    $[1,\, N + 0.999]$, so candidates $1$ to $N-1$ each own a full unit
#'    interval and candidate $N$ owns $[N,\, N + 0.999]$ -- narrower by one part
#'    in a thousand, because the upper bound stops just short of $N + 1$ instead
#'    of reaching it.
#' 2. Coordinates outside the box are clamped to the ends.
#' 3. `duplicated()` marks every coordinate after the first that lands on an
#'    already-used candidate.
#' 4. Each duplicate is replaced by the lowest index not otherwise in use, so the
#'    result always has exactly `n_sel` distinct candidates.
#' 
#' A worked case, small enough to check by hand:
#' 
## -----------------------------------------------------------------------------
#| label: decode-example
d <- decode(c(3.9, 3.2, 1.1, 7.5), N = 10, n_sel = 4)
stopifnot(all(d == c(3, 2, 1, 7)))
d

#' 
#' Truncation gives $(3, 3, 1, 7)$; the second coordinate is the duplicate; the
#' lowest index not in $\{3, 1, 7\}$ is 2; the repair returns $(3, 2, 1, 7)$. The
#' same mechanism is what lets a warm start be injected exactly: a seed is written
#' into the population as `index + 0.5`, the middle of its own interval, and
#' decodes back to itself.
#' 
## -----------------------------------------------------------------------------
#| label: decode-roundtrip
s0 <- sel_greedy(ctx, n_sel, w = 1)
seed_roundtrip <- all(decode(s0 + 0.5, ctx$N, n_sel) == s0)
stopifnot(seed_roundtrip)
c(box_lower      = 1,
  box_upper      = ctx$N + 0.999,
  width_typical  = 2 - 1,                       # candidate 1 owns [1, 2)
  width_last     = (ctx$N + 0.999) - ctx$N,     # candidate N owns [N, N+0.999]
  seed_roundtrip = seed_roundtrip)

#' 
#' Duplicates are repaired **deterministically**. A stochastic repair would make
#' the fitness noisy, and a noisy fitness stops DE converging -- the same parameter
#' vector must always score the same.
#' 
## -----------------------------------------------------------------------------
#| label: decode-determinism
set.seed(3)
p1 <- runif(n_sel, 1, ctx$N + 1)
p2 <- runif(n_sel, 1, ctx$N + 1)
d1 <- decode(p1, ctx$N, n_sel)
d2 <- decode(p2, ctx$N, n_sel)
stopifnot(length(unique(d1)) == n_sel, length(unique(d2)) == n_sel,
          all(c(d1, d2) >= 1 & c(d1, d2) <= ctx$N),
          identical(d1, decode(p1, ctx$N, n_sel)))
c(unique_1 = length(unique(d1)), unique_2 = length(unique(d2)),
  collisions_repaired = sum(duplicated(as.integer(p1))))

#' 
#' ::: {.callout-important}
#' ## A bias in the repair, measured
#' 
#' The repair fills in the lowest free indices. It is marked in the source with a
#' `ponytail:` comment naming the limit and the upgrade path -- switch to
#' "nearest free" if the DE ever stalls. What the bias is can be measured on random
#' vectors:
#' 
## -----------------------------------------------------------------------------
#| label: repair-bias
set.seed(3)
rb <- t(replicate(2000, {
  p   <- runif(n_sel, 1, ctx$N + 1)
  dup <- duplicated(as.integer(p))
  fill <- decode(p, ctx$N, n_sel)[dup]                 # the repaired members
  c(n_dup = sum(dup), same_B_line = sum(ctx$ped$b[fill] == min(ctx$ped$b)))
}))
c(vectors = nrow(rb), duplicates_per_vector = mean(rb[, "n_dup"]),
  share_repaired_on_one_B_line = sum(rb[, "same_B_line"]) / sum(rb[, "n_dup"]))

#' 
#' Over 2,000 random vectors there are `r fmt(mean(rb[, "n_dup"]), 2)` duplicates per
#' vector, and `r fmt(100 * sum(rb[, "same_B_line"]) / sum(rb[, "n_dup"]), 0)`% of the
#' repaired members are crosses with the same B parent (line `r min(ctx$ped$b)`),
#' because candidates $1, \dots, L_A$ are the crosses of that line with each A line.
#' So the bias is not a diffuse tilt toward low-numbered candidates: it adds about
#' `r fmt(mean(rb[, "n_dup"]), 1)` uses of one B line to each random vector, which
#' interacts with the cap. Whether it changes the plans the DE returns is **not
#' measured** here; the line usage of the returned plans was not examined.
#' :::
#' 
#' ### A third encoding: one weight per line
#' 
#' @sec-collapse showed that $\theta$ depends only on the line-usage vector. That
#' makes the third encoding available, and one that changes what the coordinates
#' *mean*: one weight per **line**, dimension $L$. Against the $N$-key vector that
#' is a collapse from `r format(max(de$dim), big.mark = ",")` coordinates to
#' `r min(de$dim)` in the cached run of @sec-combinatorial-cached. Against the $n$ coordinates `sel_de()`
#' actually searches it is a different trade, which the cached run does not record
#' ($n$ is not in the file), and the numbers below say which of the two comparisons
#' is which.
#' 
## -----------------------------------------------------------------------------
# the function body only: printing the object adds <bytecode> and <environment> lines
cat(deparse(decode_lines), sep = "\n")

#' 
#' The line weight shifts each hybrid's score by the weights of its two parents,
#' and hybrids are taken greedily subject to the per-line usage cap -- so the cap is
#' satisfied **by construction** rather than by penalty. In detail:
#' 
#' 1. Each candidate scores `ctx$index + w_div * (p[a] + p[b])`, with `p` the
#'    line-weight vector being searched and `w_div = 3` by default. A line's
#'    weight therefore moves every cross it parents, which is what makes the
#'    decision a *line* decision.
#' 2. Candidates are taken in decreasing score, skipping any whose parents have
#'    reached `max_use`.
#' 3. If the cap makes `n_sel` unreachable, the selection is topped up ignoring
#'    it, and the fitness function's penalty term then sees the violation -- so
#'    an infeasible cap degrades gracefully instead of returning a short vector.
#' 
#' At `p = 0` the decoder is exactly capped truncation, which is the natural zero
#' of the encoding; @sec-advanced verifies that identity numerically where the
#' encoding is actually driven.
#' 
#' ### The four restrictions {#sec-combinatorial-restrictions}
#' 
#' The only measurement of the $N$-key encoding in this book is a cached run
#' (@sec-choosing-search previews it) under four simultaneous restrictions on the
#' plan. They are defined here once; @sec-choosing-search points to this
#' section, in @tbl-combinatorial-restrictions. With $k_a$ the number of uses of line $a$ (above), $\sum_a k_a = 2n$:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-restrictions
#| tbl-colwidths: [20, 38, 22, 20]
#| tbl-cap: "The four restrictions of the cached run of `de_constraints.csv`. Columns: the restriction; the quantity it limits ($k_a$: uses of line $a$, $\\sum_a k_a = 2n$; $\\mathcal{A}$: the lines of pool A); the limit of the cached run as @sec-choosing-search states it (the file records outcomes, not limits); the argument of `make_fitness_fast()` that carries it. In `make_fitness_fast()` (`R/04_fast_metrics.R`) the first, second and fourth enter the fitness as a violation divided by its own limit, and the cap as the number of parent slots above $k_{\\max}$, summed over lines, divided by the total number of uses $2n$ (not by $k_{\\max}$); all are charged at one penalty multiplier, and the multiplier of the cached run is not recorded."
knitr::kable(data.frame(
  Restriction = c("Diversity loss", "Effective number of parents",
                  "Per-line usage cap", "Pool balance"),
  Quantity = c("$\\alpha$ of @eq-ocs-alpha",
               "$N_{e,\\text{par}} = (\\sum_a k_a)^2 / \\sum_a k_a^2$",
               "$\\max_a k_a$, the cap $k_{\\max}$",
               "$\\lvert \\sum_{a \\in \\mathcal{A}} k_a / (2n) - 1/2 \\rvert$"),
  Limit = c(sprintf("$\\alpha \\le$ %s%%", lim[["loss_pct"]]),
            sprintf("$N_{e,\\text{par}} \\ge$ %s", lim[["ne_par"]]),
            sprintf("$k_{\\max} =$ %s", lim[["k_max"]]),
            sprintf("$\\le$ %s", lim[["pool"]])),
  Argument = c("`alpha_max`", "`ne_par_min`", "`max_use`", "`pool_tol`")),
  escape = FALSE)

#' 
#' The fourth restriction cannot bind in a factorial of $A \times B$ crosses: every
#' selected hybrid has one parent in pool A and one in pool B, so the $2n$ slots
#' are split exactly $n$ and $n$ for *every* plan, and the quantity in the last row
#' is 0 identically.
#' 
## -----------------------------------------------------------------------------
#| label: pool-balance-identity
set.seed(5)
share_A <- replicate(500, {
  s <- sel_random(ctx, n_sel)
  k <- tabulate(c(ctx$ped$a[s], ctx$ped$b[s]), ctx$n_lines)
  sum(k[ctx$pool == "A"]) / sum(k)
})
stopifnot(all(share_A == 0.5))
c(plans = length(share_A), min_share_A = min(share_A), max_share_A = max(share_A))

#' 
#' The cached column `pool_imbalance` is 0 in `r sum(de$pool_imbalance == 0)` of
#' `r nrow(de)` rows, which the identity requires; I infer that the cached run's
#' candidate set was such a factorial ($N =$ `r format(max(de$dim), big.mark = ",")`
#' $= 60^2$ is consistent with 60 + 60 lines, but the file does not record it).
#' The restriction therefore carries no information in this setting, and the "four
#' simultaneous restrictions" are at most three.
#' 
#' ### What the cached run compares, and what it does not {#sec-combinatorial-cached}
#' 
#' The claim that an $N$-key search is *infeasible* at this scale would be a claim
#' about every budget; the cached run measures one. It is an external file:
#' `book/data/de_constraints.csv` (9 rows: three configurations, three seeds) has
#' **no producer in this repository** -- no target of `book/scripts/regenerate.R`
#' writes it, and its code is not available here -- so it cannot be regenerated or
#' re-run, and nothing below is reproducible from this repository beyond arithmetic
#' on the stored values (@sec-choosing lists the files of this kind). It is worth
#' being exact about what it compares, because **neither arm of it is `sel_de()`**.
#' Both are driven through `make_fitness_fast()`, at the cached-run scale, under the
#' four restrictions above. One arm is `decode_rank()` -- one random key per
#' *hybrid*, dimension `r format(max(de$dim), big.mark = ",")`. The other is
#' `decode_lines()`, dimension `r min(de$dim)`. Neither is warm-started. The file
#' does not record the number selected $n$, the DE population size `NP`, the
#' iteration count or the penalty multiplier. Its outcomes are in
#' @tbl-combinatorial-de-cached.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-de-cached
#| echo: false
#| tbl-colwidths: [24, 7, 9, 9, 9, 8, 9, 8, 10, 7]
#| tbl-cap: "Cached external run, `de_constraints.csv`: equal evaluation budget per run, three seeds per configuration, cached-run scale. Columns: configuration (search encoding / constraint handler); dimension; mean index; minimum and maximum over the three seeds (the range, not a confidence interval); loss of gene diversity $\\alpha$ in percent; effective number of parents $N_{e,\\text{par}}$; maximum uses of one line; pool imbalance; seconds. Limits as in @tbl-combinatorial-restrictions. Every row is feasible (the chunk asserts it)."
agg <- do.call(rbind, lapply(split(de, de$encoding), function(d) data.frame(
  encoding     = d$encoding[1],
  dim          = d$dim[1],
  index        = mean(d$index),
  index_min    = min(d$index),
  index_max    = max(d$index),
  `loss %`     = mean(d$loss_pct),
  `Ne parents` = mean(d$Ne_parents),
  `max uses`   = mean(d$max_use),
  `pool imbalance` = mean(d$pool_imbalance),
  seconds      = mean(d$secs),
  check.names  = FALSE)))
stopifnot(all(de$feasible))
knitr::kable(fmt(agg, 3), digits = 3, row.names = FALSE,
             col.names = c("encoding", "dim", "mean index", "min index", "max index",
                           "loss (%)", "Ne parents", "max uses", "pool imbalance", "seconds"))

#' 
## -----------------------------------------------------------------------------
#| label: encoding-spread
#| echo: false
hk <- de[de$encoding == "hybrid keys / penalty", ]
hr <- de[de$encoding == "hybrid keys / repair", ]
lw <- de[de$encoding == "line weights / repair", ]
stopifnot(isTRUE(all.equal(hk$index, hr$index)),
          isTRUE(all.equal(hk$Ne_parents, hr$Ne_parents)))

#' 
#' *Result.* At the same budget of `r format(unique(de$evaluations), big.mark = ",")`
#' evaluations the $N$-key search reaches a mean index of `r fmt(mean(hk$index), 3)`
#' (seed range `r fmt(min(hk$index), 3)` to `r fmt(max(hk$index), 3)`) and the
#' line-weight search `r fmt(mean(lw$index), 3)` (`r fmt(min(lw$index), 3)` to
#' `r fmt(max(lw$index), 3)`): a difference of `r fmt(mean(lw$index) - mean(hk$index), 2)`
#' index units, with non-overlapping seed ranges. (No ratio is quoted: the index has
#' no natural zero.) In the $N$-key arm the diversity-loss and $N_{e,\text{par}}$
#' restrictions are slack: $N_{e,\text{par}}$
#' is `r fmt(min(hk$Ne_parents), 1)` to `r fmt(max(hk$Ne_parents), 1)` against a floor
#' of `r lim[["ne_par"]]`, loss is `r fmt(min(hk$loss_pct), 2)` to
#' `r fmt(max(hk$loss_pct), 2)`% against `r lim[["loss_pct"]]`%. The cap is not slack
#' in every seed: the largest use is `r paste(hk$max_use, collapse = ", ")` against a
#' cap of `r lim[["k_max"]]`, reached (not exceeded) in
#' `r sum(hk$max_use == lim[["k_max"]])` of 3 seeds. In the line-weight
#' arm $N_{e,\text{par}}$ is `r fmt(min(lw$Ne_parents), 2)` to
#' `r fmt(max(lw$Ne_parents), 2)` and loss `r fmt(min(lw$loss_pct), 2)` to
#' `r fmt(max(lw$loss_pct), 2)`%, at the $N_{e,\text{par}}$ floor and near the loss
#' limit, and the largest use is
#' `r lim[["k_max"]]` in every seed -- which the decoder guarantees by construction.
#' Penalty and repair returned numerically identical outcomes in the $N$-key arm for
#' all three seeds (the file stores outcomes, not plans); no line-weight arm with a penalty was run.
#' 
#' *Interpretation, and what limits it.* Feasible plans with index
#' `r fmt(mean(lw$index), 2)` exist for this problem (the line-arm plans), so the
#' $N$-key plans at `r fmt(mean(hk$index), 2)` are not constrained optima. A slack
#' diversity or $N_{e,\text{par}}$ restriction at the end of a run is here the sign
#' of an unconverged search, not of a conservative plan (@sec-choosing-search reads
#' it the same way); the cap, reached in `r sum(hk$max_use == lim[["k_max"]])` of 3
#' seeds, is on its boundary and supports no such inference. That follows from
#' @tbl-combinatorial-de-cached; it is not a general rule. Four limits apply.
#' 
#' (a) *Budget.* With `NP` at least ten times the number of parameters, the guidance
#' of the `DEoptim.control` help page of the package [@mullen2011],
#' `r format(max(de$dim), big.mark = ",")` parameters call for
#' `r format(10 * max(de$dim), big.mark = ",")` population members, so
#' `r format(unique(de$evaluations), big.mark = ",")` evaluations are
#' `r fmt(unique(de$evaluations) / (10 * max(de$dim)), 2)` generations; at
#' `r min(de$dim)` parameters they are about
#' `r fmt(unique(de$evaluations) / (10 * min(de$dim)), 0)`. The `NP` of the cached
#' run was not recorded, so I cannot say that either arm followed the guidance. The
#' $N$-key search is under-powered by construction at this budget; the result is a
#' statement about that budget, not about the encoding at any budget.
#' 
#' (b) *Handlers.* The comparison is between two encodings through the same fitness,
#' not between two constraint handlers. The identity of penalty and repair in the
#' $N$-key arm is not explained. One candidate, an inference from the package code
#' and not a test (the cached run's own code is not available): the $N$-key fitness
#' calls `decode_rank()`, which takes no `max_use` (`R/04_fast_metrics.R`), so
#' for that arm "penalty" and "repair" would be the same function. The line decoder
#' satisfies the cap by construction, so "uses = `r lim[["k_max"]]`" in the line arm
#' is not evidence that the search found the boundary, and nothing here says that
#' the constraint handler does or does not matter.
#' 
#' (c) *Replication.* Three seeds, one setup, no interval.
#' 
#' (d) *Not `sel_de()`.* The benchmark of @sec-advanced is the measurement closest
#' to the question of which encoding wins in the setting this chapter uses
#' (@tbl-combinatorial-de-lines):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-de-lines
#| echo: false
#| tbl-cap: "`sel_de()` (the $n$-key encoding) against the line-encoded `sel_de_fast()`, from `search_benchmark.csv` (3 seeds per method and scale; regenerated in this repository by `regenerate.R search`). Columns: scale; cap (none, or `max_use` at that scale); mean index of each; the paired difference, `sel_de()` minus line-encoded, with its standard error over the 3 seeds; the three per-seed differences. A standard error of 0 means the three differences are equal, not that the difference is known."
cmp <- do.call(rbind, lapply(
  list(c("book", "de_hybrid", "de_lines"), c("production", "de_hybrid", "de_lines"),
       c("book", "de_hybrid_cap", "de_lines_cap"),
       c("production", "de_hybrid_cap", "de_lines_cap")),
  function(a) {
    p <- bpair(a[[1]], a[[2]], a[[3]])
    data.frame(scale = a[[1]],
               cap = if (grepl("_cap$", a[[2]])) as.character(bs[a[[1]], "cap"]) else "none",
               `sel_de()` = mean(bv(a[[1]], a[[2]])),
               `line-encoded` = mean(bv(a[[1]], a[[3]])),
               difference = p[["d"]], `s.e.` = p[["se"]],
               `per seed` = paste(fmt(bv(a[[1]], a[[2]]) - bv(a[[1]], a[[3]]), 4),
                                  collapse = ", "),
               check.names = FALSE)
  }))
knitr::kable(fmt(cmp, 4), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: de-lines-numbers
#| include: false
pb <- bpair("book", "de_hybrid", "de_lines")
pp <- bpair("production", "de_hybrid", "de_lines")
t_pp <- pp[["d"]] / pp[["se"]]

#' 
## -----------------------------------------------------------------------------
#| label: capped-seeds
#| include: false
# The capped DE rows of search_benchmark.csv at the benchmark book scale: instance,
# cap, null (B = 500, B_full = 50) and DE settings (NP = 100, itermax = 300) as in
# book/scripts/regenerate.R. Only the book half of the file is rerun here.
cap_b  <- bs["book", "cap"]
gd_b   <- null_distribution(ctx, n_sel, B = 500, B_full = 50)$gd_ref
cap_seed_plans <- lapply(seed_w, function(w) sel_greedy(ctx, n_sel, w = w, max_use = cap_b))
cap_seed_idx   <- vapply(cap_seed_plans, mean_index, numeric(1), ctx = ctx)
cap_seed_alpha <- vapply(cap_seed_plans, alpha_loss, numeric(1), ctx = ctx, gd_ref = gd_b)
n_cap_sets <- length(unique(lapply(cap_seed_plans, sort)))
n_cap_vals <- sum(!duplicated(round(cbind(cap_seed_idx, cap_seed_alpha), 8)))
cap_best <- which.max(ifelse(cap_seed_alpha <= alpha_max, cap_seed_idx, -Inf))
cap_tr <- sel_truncation_cap(ctx, n_sel, cap = cap_b)
de_cap <- lapply(1:3, function(sd_) {
  set.seed(sd_)
  suppressWarnings(sel_de(ctx, n_sel, alpha_max, gd_b, NP = 100, itermax = 300,
                          max_use = cap_b))
})
fctx <- fast_ctx(ctx)
dl_cap <- lapply(1:3, function(sd_) {
  set.seed(sd_)
  suppressWarnings(sel_de_fast(fctx, n_sel, gd_b, alpha_max, max_use = cap_b,
                               NP = 100, itermax = 300))
})
de_is_seed <- vapply(de_cap, function(r)
  any(vapply(cap_seed_plans, setequal, logical(1), r)), logical(1))
de_cap_idx <- vapply(de_cap, mean_index, numeric(1), ctx = ctx)
dl_cap_idx <- vapply(dl_cap, mean_index, numeric(1), ctx = ctx)
# Structural facts, platform-independent: a seeded DE cannot return less than its best
# feasible seed, and the lines route starts from capped truncation. That the returns
# EQUAL those starting plans is an outcome of the DE run on this platform: it is
# printed in the text (counts below) and a warning is raised if it does not hold, but
# it does not halt the render. The cached file is provenance: its distance to this
# rerun is printed, and only an order-of-magnitude agreement (well under one seed
# standard deviation of the index) is required.
csv_dev <- max(abs(c(de_cap_idx - bv("book", "de_hybrid_cap"),
                     dl_cap_idx - bv("book", "de_lines_cap"))))
stopifnot(all(de_cap_idx >= cap_seed_idx[cap_best] - 1e-9),
          all(dl_cap_idx >= mean_index(cap_tr, ctx) - 1e-9),
          csv_dev < 0.05)
cap_is_start <- all(abs(de_cap_idx - cap_seed_idx[cap_best]) < 1e-9) &&
  all(abs(dl_cap_idx - mean_index(cap_tr, ctx)) < 1e-9)
if (!cap_is_start)
  warning("capped DE rows are not the starting plans on this platform: ",
          "the interpretation in the text must be re-read")

#' 
#' *Result.* Uncapped, `sel_de()` is ahead of the line-encoded DE by
#' `r fmt(pb[["d"]], 3)` (s.e. `r fmt(pb[["se"]], 3)`) at the benchmark book scale,
#' `r fmt(pb[["d"]] / pb[["se"]], 0)` standard errors with all three seed differences
#' positive, and by `r fmt(pp[["d"]], 3)` (s.e. `r fmt(pp[["se"]], 3)`) at the
#' benchmark production scale, `r fmt(t_pp, 1)` standard errors on 2 degrees of
#' freedom (two-sided $p =$ `r fmt(2 * pt(-abs(t_pp), 2), 2)`): not resolved by three
#' seeds. Capped, the three seed differences are identical at the book scale
#' (`r fmt(bpair("book", "de_hybrid_cap", "de_lines_cap")[["d"]], 4)`, standard
#' deviation 0) and 0 at the production scale; every capped cell has a seed standard
#' deviation of 0. At the benchmark book scale the DE's own starting points account
#' for that (chunk `capped-seeds`, which reproduces the file's `de_hybrid_cap` and
#' `de_lines_cap` index values to within `r format(csv_dev, scientific = TRUE, digits = 2)`; its null uses $B$ = 500 as the benchmark
#' does, this chapter's own `gd_ref` uses 400). The eight default seeds of
#' `sel_de()` under a cap of `r cap_b` are `r n_cap_sets` distinct plans with
#' `r n_cap_vals` distinct pairs of index and $\alpha$; the best feasible one has index
#' `r fmt(cap_seed_idx[cap_best], 4)` and $\alpha$ `r fmt(100 * cap_seed_alpha[cap_best], 3)`%.
#' `sel_de()` returned that index in `r sum(abs(de_cap_idx - cap_seed_idx[cap_best]) < 1e-9)`
#' of 3 seeds, and `r sum(de_is_seed)` of the 3 returned plans are identical, as sets,
#' to one of the eight seed plans. `sel_de_fast()`, whose decoder at $p = 0$ is capped
#' truncation (@sec-advanced), returned the index of capped truncation
#' (`r fmt(mean_index(cap_tr, ctx), 4)`) in
#' `r sum(abs(dl_cap_idx - mean_index(cap_tr, ctx)) < 1e-9)` of 3 seeds. *Interpretation,
#' and what limits it:* at this scale and these settings (`NP` = 100, `itermax` = 300,
#' cap `r cap_b`) the capped DE rows are the value of a starting plan of the DE (the best feasible
#' of the eight seeds for `sel_de()`, capped truncation for `sel_de_fast()`), not
#' three searches that converged to one optimum, so the exact agreement of
#' `de_hybrid_cap` with `tempering_cap` and of `de_lines_cap` with `ocs_round_cap` is
#' agreement of that value with the other route's value, and the gap of
#' `r fmt(bpair("book", "de_hybrid_cap", "de_lines_cap")[["d"]], 4)` between the two DE
#' rows is the difference between two starting plans. Whether a longer run would
#' improve on the starting plan was not run. At the benchmark production scale the
#' same mechanism is a hypothesis: that half of the file was not rerun here.
#' *Interpretation of the comparison:* the benchmark supports "`sel_de()` ahead of the
#' line-encoded DE" only without a cap and resolved only at the benchmark book scale;
#' with a cap the book-scale gap is the difference between two starting plans and
#' there is none at the production scale. The cached run's verdict is on the $N$-key
#' encoding at its budget, not on `sel_de()`.
#' 
#' Nor is the cached run a claim that one evaluation is cheaper. It is not, and
#' @sec-scaling measures both.
#' 
#' > The cached run shows that, at its budget, one random key per hybrid reaches far
#' > less than one weight per line under four restrictions, with the diversity and
#' > $N_{e,\text{par}}$ restrictions slack in the former and the cap reached in
#' > `r sum(hk$max_use == lim[["k_max"]])` of the three seeds. It does not show that an $N$-dimensional encoding is
#' > infeasible at larger budgets, and it does not compare constraint handlers in the
#' > encoding that works. Which of two viable encodings wins in the setting of this
#' > chapter has to be measured, and @sec-advanced measures it.
#' 
#' ## Differential evolution {#sec-combinatorial-de}
#' 
#' The run, as a procedure:
#' 
#' 1. Fix `n_sel` first, then obtain `gd_ref` from `null_distribution()` **at that
#'    same size**. A reference computed at another size is a different quantity
#'    and every $\alpha$ downstream is wrong by a fixed factor.
#' 2. Choose $\alpha_{\max}$ below $\alpha_{\text{trunc}}$, printed at the top of
#'    this chapter, by the procedure of @sec-ocs.
#' 3. Call `sel_de()`. It builds its warm start, injects it into the initial
#'    population, and hands `DEoptim` the fitness
#'    $-(\bar u_S - 1000 \cdot \text{viol})$ to minimise, with
#'    $\text{viol} = \max(0, \alpha - \alpha_{\max})$, an absolute excess in units of
#'    $\alpha$ -- plus, when `max_use` is set, the cap term defined above.
#' 4. Check the returned plan before using it: realised $\alpha$ against the
#'    budget, `max_line`, $N_{e,\text{par}}$, and the gap to the bound. The
#'    diversity constraint is a **penalty**, so a returned plan is not guaranteed
#'    feasible -- the violation is only made expensive.
#' 
## -----------------------------------------------------------------------------
# the function body only: printing the object adds <bytecode> and <environment> lines
cat(deparse(sel_de), sep = "\n")

#' 
## -----------------------------------------------------------------------------
#| label: de-run
set.seed(9)
de_idx <- suppressWarnings(
  sel_de(ctx, n_sel, alpha_max = alpha_max, gd_ref = null$gd_ref,
         NP = 120, itermax = 250))

fmt(c(index      = mean_index(de_idx, ctx),
      alpha_pct  = 100 * alpha_loss(de_idx, ctx, null$gd_ref),
      budget_pct = 100 * alpha_max,
      Ns         = status_number(de_idx, ctx),
      Ne_parents = ne_parents(de_idx, ctx)), 3)

#' 
#' In this one run (seed 9) the realised loss sits just inside the budget, as it
#' would if the constraint were active. With `penalty = 1000` multiplying the
#' *absolute* violation, one tenth of a percentage point of excess loss costs a full
#' index standard deviation. Whether the penalty is correctly scaled is not tested by
#' one run: the counts of plans within budget over many seeds, which are the
#' evidence, are in @sec-combinatorial-budget (`over budget` column) and
#' @sec-combinatorial-frontier. A plan that came back well inside the budget at a low
#' index would be consistent with a penalty that dominated, but also with a cap or an
#' unconverged search, and one run cannot tell them apart.
#' 
#' ### The warm start {#sec-combinatorial-warm}
#' 
#' `sel_de()` seeds its initial population with a greedy sweep, and the package
#' keeps that seeding as a design decision. An earlier version of its documentation
#' stated a stronger form -- that at roughly 100 integer dimensions
#' $4.5 \times 10^5$ evaluations are not enough to beat greedy without it; the
#' current documentation calls that a historical figure of which no run is recorded
#' in this repository. I did not rerun it and it is not used here. What is measured
#' below is the effect at book scale, 20 seeds per arm, with the chapter's own calls
#' (`NP` = `r de_cfg$NP[1]`, `itermax` = `r de_cfg$itermax[1]`, i.e.
#' `r ev(de_cfg$evaluations[1])` evaluations); that is the only evaluation budget at
#' which a cold start was run.
#' 
#' Five initial populations (@tbl-combinatorial-warm, @fig-combinatorial-warm-start), each `NP = 120` rows with the first rows overwritten by
#' the seeds: `cold`, one random plan; `w = 0 only`, the maximum-diversity plan;
#' `truncation only`; `default`, the eight greedy plans `sel_de()` builds for
#' itself (`seeds = NULL`); and `default + best greedy`, those eight and the best
#' feasible plan of the fine $\omega$ grid. In every arm the rest of the population
#' is uniform random keys. The arms share the seed and `NP`; they do not share the
#' random part of the initial population (the cold arm draws its one plan before
#' the keys, the others do not), so pairing by seed removes no initial-population
#' variance, and the standard errors below are of differences by seed for
#' convenience only.
#' 
## -----------------------------------------------------------------------------
#| label: warm-ablation
best_fine <- gf$plans[[best_within(gf, alpha_max)]]       # best feasible greedy, 60-value grid
best_bench <- gb$plans[[best_within(gb, alpha_max)]]      # ... and on the benchmark grid
# seed_w, the grid sel_de() hard-codes, is defined in the `round-grids` chunk above
default_seeds <- lapply(seed_w, function(w) sel_greedy(ctx, n_sel, w = w))
arms <- list(`cold` = NULL,
             `w = 0 only` = list(default_seeds[[1]]),
             `truncation only` = list(sels[["truncation"]]),
             `default` = default_seeds,
             `default + best greedy` = c(default_seeds, list(best_fine)))
wa_runs <- lapply(1:20, function(sd_) vapply(names(arms), function(a) {
  set.seed(sd_)
  sd_arg <- if (a == "cold") list(sample.int(ctx$N, n_sel)) else arms[[a]]
  r <- suppressWarnings(
    sel_de(ctx, n_sel, alpha_max, null$gd_ref, NP = de_cfg$NP[1],
           itermax = de_cfg$itermax[1], seeds = sd_arg))
  c(index = mean_index(r, ctx), alpha = alpha_loss(r, ctx, null$gd_ref))
}, numeric(2)))
pick <- function(what) data.frame(seed = 1:20, t(vapply(wa_runs, function(m) m[what, ],
                                                         numeric(length(arms)))),
                                  check.names = FALSE)
wa <- pick("index")          # one row per seed, one column per initial population
wa_alpha <- pick("alpha")    # the alpha of the same plans, against `alpha_max`
# the `default` arm at seed 9 is the plan `de_idx` of the previous chunk: same call, same seed
stopifnot(isTRUE(all.equal(wa[["default"]][wa$seed == 9], mean_index(de_idx, ctx))))
arm_names <- names(arms)
wtab <- do.call(rbind, lapply(arm_names, function(a) {
  d <- wa[[a]] - wa[["cold"]]
  data.frame(arm = a, mean = mean(wa[[a]]), sd = sd(wa[[a]]),
             min = min(wa[[a]]), max = max(wa[[a]]),
             `minus cold` = mean(d), `s.e.` = sd(d) / sqrt(length(d)),
             `seeds above cold` = sum(d > 0),
             `over budget` = sum(wa_alpha[[a]] > alpha_max), check.names = FALSE)
}))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-warm
#| echo: false
#| tbl-cap: "Mean index of the DE plan at the 1% budget, book scale, 20 seeds (1 to 20) per initial population, `NP` = 120, `itermax` = 250 (30,000 evaluations). Columns: the initial population (@sec-combinatorial-warm); mean, standard deviation, minimum and maximum over seeds; the difference to the `cold` arm by seed, with its standard error ($n$ = 20), the number of seeds in which the arm is above `cold`, and the number of the 20 plans whose own $\\alpha$ exceeds the 1% budget."
knitr::kable(fmt(wtab, 4), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: fig-combinatorial-warm-start
#| fig-cap: "Mean index of the DE plan at the 1% budget for five initial populations (@tbl-combinatorial-warm), book scale, 20 seeds each (points; horizontal jitter only), `NP` = 120, `itermax` = 250 (30,000 evaluations). Horizontal lines: the best feasible greedy plan of the 60-value omega grid (solid) and of the 20-value benchmark grid (dashed)."
#| fig-alt: "Five columns of 20 points each, one per initial population; the cold and w-equals-0-only columns lowest, the default column higher, and the default-plus-best-greedy column highest, above two horizontal lines that mark the best feasible greedy plans."
set.seed(11)
op <- par(mar = c(9, 4, 1, 1))   # room for the longest arm name
plot(NA, xlim = c(0.5, length(arm_names) + 0.5),
     ylim = range(c(unlist(wa[arm_names]), mean_index(best_fine, ctx))),
     xaxt = "n", xlab = "", ylab = "mean index (s.d.)")
grid()                                   # first, so that it does not cover the reference lines
axis(1, seq_along(arm_names), arm_names, las = 2, cex.axis = 0.8)
for (i in seq_along(arm_names))
  points(i + runif(nrow(wa), -0.12, 0.12), wa[[arm_names[i]]], pch = 19, cex = 0.7,
         col = "#1f5f8b")
abline(h = mean_index(best_fine, ctx), lty = 1, col = "#b2182b")
abline(h = mean_index(best_bench, ctx), lty = 2, col = "#b2182b")
par(op)

#' 
#' *Result.* The `default` arm averages `r fmt(wtab$mean[wtab$arm == "default"], 3)`
#' (standard deviation `r fmt(wtab$sd[wtab$arm == "default"], 4)`) and the `cold` arm
#' `r fmt(wtab$mean[wtab$arm == "cold"], 3)` (`r fmt(wtab$sd[wtab$arm == "cold"], 4)`);
#' the difference by seed is `r fmt(wtab[["minus cold"]][wtab$arm == "default"], 3)`
#' (s.e. `r fmt(wtab[["s.e."]][wtab$arm == "default"], 3)`), positive in
#' `r wtab[["seeds above cold"]][wtab$arm == "default"]` of `r nrow(wa)` seeds, about
#' `r fmt(100 * wtab[["minus cold"]][wtab$arm == "default"] / wtab$mean[wtab$arm == "cold"], 0)`%
#' of the cold mean. The ratio of the two standard deviations is
#' `r fmt(wtab$sd[wtab$arm == "cold"] / wtab$sd[wtab$arm == "default"], 2)`
#' (variance-ratio test $p =$
#' `r fmt(var.test(wa[["cold"]], wa[["default"]])$p.value, 2)`). The `default` plan is
#' below the best feasible greedy plan of the 60-value grid
#' (`r fmt(mean_index(best_fine, ctx), 4)`) in
#' `r sum(wa[["default"]] < mean_index(best_fine, ctx))` of `r nrow(wa)` seeds, and
#' below that of the benchmark grid (`r fmt(mean_index(best_bench, ctx), 4)`) in
#' `r sum(wa[["default"]] < mean_index(best_bench, ctx))`. The one-plan arms recover
#' `r fmt(100 * wtab[["minus cold"]][wtab$arm == "w = 0 only"] / wtab[["minus cold"]][wtab$arm == "default"], 0)`%
#' (`w = 0 only`, s.e. `r fmt(wtab[["s.e."]][wtab$arm == "w = 0 only"], 3)`) and
#' `r fmt(100 * wtab[["minus cold"]][wtab$arm == "truncation only"] / wtab[["minus cold"]][wtab$arm == "default"], 0)`%
#' (`truncation only`) of the `default` difference. Adding the best feasible greedy
#' plan to the `default` seeds raises the mean to
#' `r fmt(wtab$mean[wtab$arm == "default + best greedy"], 3)`, that is
#' `r fmt(mean(wa[["default + best greedy"]] - mean_index(best_fine, ctx)), 3)` above
#' that plan on average (range
#' `r fmt(min(wa[["default + best greedy"]] - mean_index(best_fine, ctx)), 3)` to
#' `r fmt(max(wa[["default + best greedy"]] - mean_index(best_fine, ctx)), 3)`).
#' The diversity constraint is soft, so the improvement has to be read together with
#' the feasibility of the plans: `r wtab[["over budget"]][wtab$arm == "default + best greedy"]`
#' of the `r nrow(wa)` `default + best greedy` plans exceed the 1% budget (their
#' $\alpha$ runs from
#' `r fmt(100 * min(wa_alpha[["default + best greedy"]]), 3)` to
#' `r fmt(100 * max(wa_alpha[["default + best greedy"]]), 3)`%), and the numbers of
#' plans over budget are
#' `r paste0(wtab$arm, " ", wtab[["over budget"]], collapse = ", ")`.
#' 
#' *Interpretation, with its limits.* The warm start is worth about the difference
#' above at this scale and budget, in the direction of the package's design
#' decision, and a single cold run is not reportable (the cold arm's range,
#' `r fmt(diff(range(wa[["cold"]])), 3)`, is
#' `r fmt(100 * diff(range(wa[["cold"]])) / wtab[["minus cold"]][wtab$arm == "default"], 0)`%
#' of the difference being measured). A smaller spread of the warm arm is not
#' established: a ratio of `r fmt(wtab$sd[wtab$arm == "cold"] / wtab$sd[wtab$arm == "default"], 1)`
#' is what these 20 seeds show. The DE can improve on a greedy plan when that plan
#' is among its seeds (a DE cannot return a worse plan than the best of its initial
#' population, so the informative number is the size of the improvement, which is
#' positive in every seed, with
#' `r wtab[["over budget"]][wtab$arm == "default + best greedy"]` of those plans over
#' the budget). The default seeds are not that: the grid `sel_de()` hard-codes lies
#' above the crossover except for $\omega = 0$, and the best feasible greedy plan is
#' not among them. Which feature of the seeds carries the effect is **not identified**
#' by these arms: the default seeds contain few distinct plans
#' (@tbl-combinatorial-seeds), `w = 0 only` is not distinguishable from `cold` at 20
#' seeds, and `truncation only` recovers part of the effect, so the number of copies
#' of the infeasible truncation plan in the population (several in the default, one in
#' `truncation only`) may matter; an arm that varies it was not run, and a
#' "dimensional" explanation of the effect was not tested. All of this is one
#' dataset at book scale and one evaluation budget, `r ev(de_cfg$evaluations[1])`: the
#' cold arm and the five-arm ablation were not run at another evaluation budget
#' (@sec-combinatorial-budget runs the default warm start alone at two larger ones) and I did not
#' measure either at another scale. Widening the seed grid is a change to the package rather than to the call, and it
#' is not made here: every number in this book was produced with `sel_de()` as it
#' stands.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-seeds
#| tbl-cap: "The eight seeds `sel_de()` builds for itself (greedy plans at the listed index weights `w`), book scale, 1% budget. Columns: `w`; mean index; $\\alpha$ in percent; the fitness of `make_fitness()` on the penalised scale (minimised; a random plan scores near zero)."
fit <- make_fitness(ctx, n_sel, alpha_max, null$gd_ref)
seeds <- default_seeds
n_trunc_seeds <- sum(vapply(seeds, setequal, logical(1), sels[["truncation"]]))
n_distinct_seeds <- length(unique(lapply(seeds, sort)))
knitr::kable(fmt(data.frame(
  w         = seed_w,
  index     = vapply(seeds, mean_index, numeric(1), ctx = ctx),
  alpha_pct = 100 * vapply(seeds, alpha_loss, numeric(1), ctx = ctx,
                           gd_ref = null$gd_ref),
  fitness   = vapply(seeds, function(s) fit(s + 0.5), numeric(1))), 4),
  row.names = FALSE, col.names = c("w", "index", "alpha (%)", "fitness"))

#' 
#' Of the eight seeds, `r n_trunc_seeds` are the truncation plan, so there are
#' `r n_distinct_seeds` distinct plans: the hard-coded grid lies above the
#' crossover measured in the `w-units` chunk, at every value but $\omega = 0$. At the 1% budget the truncation plan is infeasible,
#' which the penalty converts into a fitness of about
#' `r fmt(fit(seeds[[2]] + 0.5), 0)` on a scale where a random plan scores near
#' zero; the one feasible seed is the $\omega = 0$ plan at index
#' `r fmt(mean_index(seeds[[1]], ctx), 3)`.
#' 
#' The limitation, stated where the result is: at book scale and
#' `r ev(de_cfg$evaluations[1])` evaluations the warm-started DE
#' (`r fmt(mean_index(de_idx, ctx), 3)` at seed 9, `r fmt(wtab$mean[wtab$arm == "default"], 3)`
#' over 20 seeds) is still below the best feasible greedy plan of both grids
#' (`r fmt(mean_index(best_fine, ctx), 3)` and `r fmt(mean_index(best_bench, ctx), 3)`)
#' at the 1% budget. At that evaluation budget the DE has no advantage in raw
#' index; it is parameterised by $\alpha_{\max}$, so it can be asked for a budget the
#' greedy grid does not happen to land on. Whether that is worth more than a denser
#' greedy sweep is tested at the 1% budget in @sec-combinatorial-grid, after the
#' evaluation budget has been varied (@sec-combinatorial-budget). In `search_benchmark.csv`
#' (book scale, 3 seeds, its own null of 500 draws and not this chapter's) the local
#' search of @sec-localsearch reached an index of `r fmt(bmean("book", "anneal"), 3)`
#' (annealing) and `r fmt(bmean("book", "hill"), 3)` (hill-climbing), against
#' `r fmt(bmean("book", "de_hybrid"), 3)` for `sel_de()` and
#' `r fmt(bmean("book", "greedy"), 3)` for the best feasible plan of the 20-value
#' benchmark-grid sweep, in `r fmt(bmean("book", "anneal", "secs"), 2)` s against
#' `r fmt(bmean("book", "de_hybrid", "secs"), 2)` s for `sel_de()` and
#' `r fmt(bmean("book", "greedy", "secs"), 3)` s for that sweep
#' (@sec-advanced-lsvsde). It was not compared with the 500- or 5,000-value sweeps of
#' @sec-combinatorial-grid, so "faster than the DE" is the whole of what the file
#' supports about wall-clock.
#' 
#' ### The evaluation budget {#sec-combinatorial-budget}
#' 
#' Every `sel_de()` run above has `NP` $\times$ `itermax` =
#' `r ev(de_cfg$evaluations[1])` evaluations, and the frontier below has
#' `r ev(ev_front)`, against the printed default of `r ev(de_cfg$evaluations[3])`
#' (the listing of `sel_de()` in @sec-combinatorial-de). The same function and the same call, changing only
#' `NP` and `itermax`, was run at three evaluation budgets at the 1% diversity budget, seeds 1 to 10, with
#' `set.seed()` immediately before each run and the default warm start (`seeds = NULL`)
#' in every one. Evaluations are nominal, `NP` $\times$ `itermax`; `DEoptim` also
#' evaluates the initial population. The first configuration repeats the `default`
#' arm of @tbl-combinatorial-warm for seeds 1 to 10, which the chunk asserts. The
#' two steps are not of one kind: from the first configuration to the second only
#' `itermax` changes (`r de_cfg$itermax[1]` to `r de_cfg$itermax[2]`); from the second
#' to the third `NP` goes from `r de_cfg$NP[2]` to `r de_cfg$NP[3]` and `itermax` from
#' `r de_cfg$itermax[2]` to `r de_cfg$itermax[3]`, so the eight default seeds are
#' `r fmt(100 * 8 / de_cfg$NP[1], 1)`% of the initial population in the first two and
#' `r fmt(100 * 8 / de_cfg$NP[3], 1)`% in the third. "Evaluation budget" below
#' therefore names the pair (`NP`, `itermax`), and the effect of `NP` is not separated
#' from that of `itermax`. The outcomes are in @tbl-combinatorial-budget and, against greedy and against
#' the budget, in @tbl-combinatorial-budget-position.
#' 
## -----------------------------------------------------------------------------
#| label: de-budget
bud <- do.call(rbind, lapply(seq_len(nrow(de_cfg)), function(i)
  do.call(rbind, lapply(1:10, function(sd_) {
    set.seed(sd_)
    t0 <- proc.time()[["elapsed"]]
    r <- suppressWarnings(sel_de(ctx, n_sel, alpha_max, null$gd_ref,
                                 NP = de_cfg$NP[i], itermax = de_cfg$itermax[i]))
    data.frame(config = de_cfg$label[i], seed = sd_, index = mean_index(r, ctx),
               alpha = alpha_loss(r, ctx, null$gd_ref),
               secs = proc.time()[["elapsed"]] - t0)
  }))))
# same seeds, same code, same session as the `wa` runs above: consistency to 1e-6
stopifnot(isTRUE(all.equal(bud$index[bud$config == "chapter"],
                           wa[["default"]][wa$seed <= 10], tolerance = 1e-6)))
gf_best <- mean_index(best_fine, ctx); gb_best <- mean_index(best_bench, ctx)
bud_tab <- do.call(rbind, lapply(seq_len(nrow(de_cfg)), function(i) {
  d <- bud[bud$config == de_cfg$label[i], ]
  data.frame(NP = de_cfg$NP[i], itermax = de_cfg$itermax[i],
             evaluations = de_cfg$evaluations[i],
             `mean index` = mean(d$index), sd = sd(d$index),
             min = min(d$index), max = max(d$index),
             `above fine greedy` = sum(d$index > gf_best),
             `above benchmark greedy` = sum(d$index > gb_best),
             `over budget` = sum(d$alpha > alpha_max),
             `above fine greedy, within budget` = sum(d$index > gf_best & d$alpha <= alpha_max),
             `max excess (pp)` = 100 * max(0, d$alpha - alpha_max),
             `mean alpha (%)` = 100 * mean(d$alpha), `mean seconds` = mean(d$secs),
             check.names = FALSE)
}))
# The reading below rests on the means (margins: 30,000 evaluations far below the
# 60-value plan, the two larger budgets above it by several standard errors of the
# 10-seed mean). The per-seed counts are properties of seeds 1 to 10 and are printed
# inline from bud_tab, not asserted.
stopifnot(bud_tab[["mean index"]][1] < gf_best,
          all(bud_tab[["mean index"]][2:3] > gf_best),
          all(diff(bud_tab[["mean index"]]) > 0))

#' 
## -----------------------------------------------------------------------------
#| label: de-budget-fresh
# Seeds 1 to 10 are the seeds of the table; the 120,000-evaluation configuration is
# repeated on 30 seeds the table did not use (101 to 130), default warm start.
fresh <- do.call(rbind, lapply(101:130, function(sd_) {
  set.seed(sd_)
  r <- suppressWarnings(sel_de(ctx, n_sel, alpha_max, null$gd_ref,
                               NP = de_cfg$NP[2], itermax = de_cfg$itermax[2]))
  data.frame(seed = sd_, index = mean_index(r, ctx),
             alpha = alpha_loss(r, ctx, null$gd_ref))
}))
fresh_sum <- c(mean = mean(fresh$index), sd = sd(fresh$index),
               above = sum(fresh$index > gf_best),
               over_budget = sum(fresh$alpha > alpha_max),
               above_within = sum(fresh$index > gf_best & fresh$alpha <= alpha_max),
               max_excess_pp = 100 * max(0, fresh$alpha - alpha_max))
fmt(fresh_sum, 5)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-budget
#| echo: false
#| tbl-colwidths: [8, 12, 16, 15, 11, 11, 11, 16]
#| tbl-cap: "Outcome of `sel_de()` at three evaluation budgets, 1% budget, book scale, seeds 1 to 10 each, default warm start; only `NP` and `itermax` change. Columns: `NP`; `itermax`; nominal evaluations (`NP` times `itermax`); mean, standard deviation, minimum and maximum of the index over seeds; mean wall-clock seconds per run on this machine. The position of these plans against greedy and against the budget is in @tbl-combinatorial-budget-position."
knitr::kable(fmt(bud_tab[, c("NP", "itermax", "evaluations", "mean index", "sd", "min", "max",
                             "mean seconds")], 5), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-budget-position
#| echo: false
#| tbl-colwidths: [16, 14, 15, 11, 18, 13, 13]
#| tbl-cap: "Position of the plans of @tbl-combinatorial-budget (same runs) against greedy and against the 1% budget, by nominal evaluations. Columns: nominal evaluations; the number of the 10 plans above the best feasible greedy plan of the 60-value grid and of the 20-value benchmark grid; the number whose own $\\alpha$ exceeds the 1% budget (`over budget`); the number above the fine-grid greedy plan and within budget; the largest excess over the budget in percentage points (fixed decimals, 0.00000 is exactly no excess); the mean $\\alpha$ in percent."
tb <- fmt(bud_tab[, c("evaluations", "above fine greedy", "above benchmark greedy", "over budget",
                      "above fine greedy, within budget", "max excess (pp)", "mean alpha (%)")], 5)
tb[["max excess (pp)"]] <- sprintf("%.5f", tb[["max excess (pp)"]])  # fixed decimals, no 0e+00
knitr::kable(tb, row.names = FALSE, align = "r")

#' 
#' *Result.* The mean index is `r fmt(bud_tab[["mean index"]][1], 3)` at
#' `r ev(bud_tab$evaluations[1])` evaluations, `r fmt(bud_tab[["mean index"]][2], 3)` at
#' `r ev(bud_tab$evaluations[2])` and `r fmt(bud_tab[["mean index"]][3], 3)` at
#' `r ev(bud_tab$evaluations[3])`; the best feasible greedy plan of the 60-value grid
#' is `r fmt(gf_best, 4)`. The number of the 10 plans above it is
#' `r paste(bud_tab[["above fine greedy"]], collapse = ", ")` in that order, and
#' `r paste(bud_tab[["over budget"]], collapse = ", ")` of the 10 plans exceed the
#' budget (largest excess `r format(max(bud_tab[["max excess (pp)"]]), scientific = FALSE, digits = 2)`
#' percentage points). Among the plans within budget, the numbers above the fine-grid greedy plan
#' are `r paste(bud_tab[["above fine greedy, within budget"]], "of", 10 - bud_tab[["over budget"]], collapse = ", ")`
#' in that order. The standard
#' deviation over seeds falls from `r fmt(bud_tab$sd[1], 4)` to
#' `r fmt(bud_tab$sd[3], 4)`, and the wall-clock per run rises from
#' `r fmt(bud_tab[["mean seconds"]][1], 1)` to `r fmt(bud_tab[["mean seconds"]][3], 1)`
#' seconds on this machine.
#' 
#' *Replication on other seeds.* The 120,000-evaluation configuration was repeated on
#' 30 seeds the table did not use (101 to 130; the `de-budget-fresh` chunk): the mean
#' is `r fmt(fresh_sum[["mean"]], 4)` (standard deviation `r fmt(fresh_sum[["sd"]], 4)`),
#' `r fresh_sum[["above"]]` of the 30 plans are above the best feasible plan of the
#' 60-value grid, `r fresh_sum[["over_budget"]]` exceed the budget (by at most
#' `r format(fresh_sum[["max_excess_pp"]], scientific = FALSE, digits = 2)` percentage
#' points), and `r fresh_sum[["above_within"]]` are above that plan and within budget.
#' The 600,000-evaluation configuration was not repeated on fresh seeds.
#' 
#' *Interpretation, and what limits it.* Against the best feasible plan of the
#' 60-value grid, "the DE is below the greedy" is a statement about `r ev(ev_front)`
#' to `r ev(de_cfg$evaluations[1])` evaluations at the 1% budget. At
#' `r ev(de_cfg$evaluations[2])` and `r ev(de_cfg$evaluations[3])` evaluations the DE's
#' mean is above that plan, in `r bud_tab[["above fine greedy"]][2]` and
#' `r bud_tab[["above fine greedy"]][3]` of seeds 1 to 10 respectively (of the plans at
#' `r ev(de_cfg$evaluations[2])`, `r bud_tab[["over budget"]][2]` exceeds the budget
#' and `r bud_tab[["above fine greedy, within budget"]][2]` of the
#' `r 10 - bud_tab[["over budget"]][2]` within-budget plans are above it, as
#' printed), and in `r fresh_sum[["above"]]` of the 30 fresh seeds at
#' `r ev(de_cfg$evaluations[2])`; so against that comparator the sentence
#' does not hold at the printed defaults, and the count of
#' `r bud_tab[["above fine greedy"]][3]` of 10 is a property of
#' seeds 1 to 10 (it is `r fresh_sum[["above"]]` of 30 on the fresh seeds). The chapter applied the same objection to the cached
#' $N$-key run ("a statement about that budget"); it applies here. The comparator is
#' the 60-value sweep, whose density is a tuning choice: @sec-combinatorial-grid
#' measures what a denser sweep does to this comparison, and it is not favourable to
#' the DE. What @tbl-combinatorial-budget and @tbl-combinatorial-budget-position do not show: the other four diversity budgets of the
#' frontier were run at `r ev(ev_front)` evaluations only, so their position at a larger
#' DE budget is not known; the cold-versus-warm effect and the ablation were run at
#' `r ev(de_cfg$evaluations[1])` evaluations only, so whether the warm start is worth
#' anything at `r ev(de_cfg$evaluations[3])` is not known; whether the gain at the
#' larger budgets comes from the evaluations, from `NP`, or from the seeds working
#' together with them was not separated; and it is one dataset, one simulation seed,
#' one budget of diversity, 10 optimiser seeds in @tbl-combinatorial-budget and @tbl-combinatorial-budget-position and 30 in the replication.
#' 
#' ### Checking convergence against the bound {#sec-combinatorial-bound}
#' 
#' @sec-relaxation derived the bound. For every plan $S$ with $\theta_S \le
#' \theta_{\max}$, where $\theta_{\max} = 1 - GD_{\text{ref}}(1 - \alpha_{\max})$
#' (@eq-ocs-theta-max) and $\bar u_S$ is the mean index (@eq-ocs-problem),
#' 
#' $$\bar u_S \;\le\; \min_{\lambda \ge 0}\,\bigl[\,V(\lambda) + \lambda\,\theta_{\max}\bigr]$$
#' 
#' (@eq-ocs-bound, with $V(\lambda)$ the optimum of the continuous relaxation,
#' @eq-ocs-V; $\lambda$ the multiplier on $\theta$, in index units per unit of
#' $\theta$). Every $\lambda$ gives a valid bound, so a coarse grid costs
#' tightness, not validity. `ocs_bound()` returns the minimum over a grid of
#' $\lambda$, doubles the number of projected-gradient iterations until the value
#' changes by less than a relative $10^{-3}$, and sets a `converged` attribute:
#' a *stalling* criterion on that doubling, not a certificate
#' (@sec-relaxation). This chapter calls it the stalling flag; the column
#' `bound_certified` of `search_benchmark.csv` records the same flag and is named
#' more strongly than it deserves. An under-converged relaxation reports $V(\lambda)$
#' too small, which makes the "bound" too small, so the flag has to be read before
#' any gap is quoted (@sec-scaling).
#' 
## -----------------------------------------------------------------------------
#| label: ocs-bound
lam_grid <- 10^seq(0, 2.5, by = 1 / 6)            # 16 multipliers, as in @sec-relaxation
bound <- ocs_bound(ctx, n_sel, alpha_max, null$gd_ref, lambdas = lam_grid)
relax <- attr(bound, "relaxation")                # one row per lambda, converged
a_relax <- (null$gd_ref - relax[, "GD"]) / null$gd_ref
stopifnot(attr(bound, "converged"))
theta_max <- 1 - null$gd_ref * (1 - alpha_max)
stopifnot(isTRUE(all.equal(
  as.numeric(bound),
  min(relax[, "index"] - relax[, "lambda"] * relax[, "theta"] +
        relax[, "lambda"] * theta_max))))
c(upper_bound = as.numeric(bound), lambda_star = attr(bound, "lambda"),
  iterations = attr(bound, "iters"), converged = attr(bound, "converged"),
  theta_max = theta_max)

#' 
#' The gap of the DE plan (seed 9, `r ev(de_cfg$evaluations[1])` evaluations) to the bound is
#' `r fmt(100 * (as.numeric(bound) - mean_index(de_idx, ctx)) / as.numeric(bound), 1)`%,
#' and that of the best feasible greedy plan (fine grid)
#' `r fmt(100 * (as.numeric(bound) - mean_index(best_fine, ctx)) / as.numeric(bound), 1)`%.
#' Here the stalling flag is TRUE, at `r attr(bound, "iters")` iterations. A gap is the
#' sum of two shortfalls, that of the plan from the best discrete plan and that of
#' the best discrete plan from the bound (the bound is that of a continuous
#' relaxation of a discrete problem), and the gap alone does not separate them. At
#' the book scale the second is limited by the benchmark of @sec-advanced: its
#' simulated-annealing plan reaches `r fmt(bmean("book", "anneal"), 3)` against its own
#' bound `r fmt(bmean("book", "anneal", "bound"), 3)`, a gap of
#' `r fmt(bmean("book", "anneal", "gap_pct"), 1)`% (3 seeds; the benchmark computes
#' its reference from $B$ = 500 random subsets, this chapter from 400, hence the
#' slightly different bound). The bound quoted here at $N = 625$ is the one of
#' @sec-relaxation (same dataset, budget, multiplier grid and null draw), where the
#' shortfall of its term at $\lambda^*$ is bounded by a Frank-Wolfe duality gap (chunk
#' `ocs-certificate`); the other multipliers are not certified there, and the
#' reading below does not use that gap: it uses the 3-seed annealing gap of the
#' benchmark of @sec-advanced. So at this scale and evaluation budget most of the DE's
#' gap is the optimiser's, not the relaxation's; that reading holds only where the
#' stalling flag is TRUE and the relaxation is known to be tight. At the benchmark production
#' scale the flag is FALSE in
#' `r sum(!bench$bound_certified[bench$scale == "production"])` of
#' `r sum(bench$scale == "production")` rows, so no gap there is quoted, and "a large
#' gap means the optimiser has not converged" cannot be applied.
#' 
#' ::: {.callout-tip}
#' ## If the DE ever looks unconvincing on real data
#' 
#' @debeukelaer2018, optimising core-collection subsets with stochastic search
#' rather than DE, rank three search algorithms of the Core Hunter framework on the
#' same objective across four crop datasets -- rice, coconut, maize and pea -- in the
#' Results section "Optimizing E-NE and A-NE with local searches": parallel
#' tempering first, a genetic algorithm second, and random descent -- a plain
#' stochastic hill-climber -- third, with all twelve pairwise comparisons
#' significant under a Holm-adjusted Wilcoxon test. The objective of that comparison
#' is E-NE only, the average distance from each selected entry to its nearest other
#' selected entry (the authors state they ran these experiments only for E-NE): a
#' distance-based diversity measure, not allele coverage. The genetic algorithm
#' therefore *does* beat the hill-climber on raw score. What it does not do is win,
#' and the method that wins is the one assembled from many simple local searches run
#' in parallel (parallel tempering: replicas of random descent that exchange
#' solutions), not the one with the more elaborate update rule. That one, the
#' genetic algorithm, is population-based: it starts from randomly generated
#' solutions, recombines them by crossover and uses random descent as its mutation
#' operator (Algorithm 3 of that paper).
#' 
#' The inference, stated separately from that result and limited by it: extra
#' sophistication in the update rule, a population with crossover over the same
#' random descent, bought a rank there and not the win. That is a weak reason to spend
#' complexity on the optimiser; and the DE, like that genetic algorithm, is a
#' population method with recombination, so the ranking gives no reason to expect it
#' to be the right one. It is one application, on a
#' distance-based objective without an index or a coancestry budget, so it
#' transfers as a prior about where effort pays and not as a result. That
#' direction is taken up in @sec-advanced, which builds the local search on the
#' `O(L)` swap this package already had and measures it against the DE at equal
#' wall-clock.
#' :::
#' 
#' ## The full frontier {#sec-combinatorial-frontier}
#' 
#' One optimisation per budget, which is the $\varepsilon$-constraint method of
#' @haimes1971: maximise one objective (the index) subject to a bound on the other
#' ($\alpha \le \alpha_{\max}$). Each point is a plan that can be put in front of a
#' committee, described by the budget it respects rather than by an exchange rate
#' nobody can interpret. Each budget is run with 10 seeds, at `NP` = 100 and
#' `itermax` = 180: `r ev(ev_front)` evaluations, against the `r ev(de_cfg$evaluations[3])`
#' of the printed defaults of `sel_de()`. The runs are drawn in
#' @fig-combinatorial-frontier and tabulated in @tbl-combinatorial-frontier.
#' 
## -----------------------------------------------------------------------------
#| label: full-frontier-runs
seeds_front <- 45:54
fr <- do.call(rbind, lapply(alphas, function(a) do.call(rbind, lapply(seeds_front, function(sd_) {
  set.seed(sd_)
  r <- suppressWarnings(sel_de(ctx, n_sel, a, null$gd_ref, NP = 100, itermax = 180))
  data.frame(alpha_max = a, seed = sd_, alpha = alpha_loss(r, ctx, null$gd_ref),
             index = mean_index(r, ctx), Ne_par = ne_parents(r, ctx))
}))))
front <- do.call(rbind, lapply(split(fr, fr$alpha_max), function(d) data.frame(
  alpha_max = d$alpha_max[1], DE_mean = mean(d$index), DE_sd = sd(d$index),
  DE_min = min(d$index), DE_max = max(d$index), alpha_mean = mean(d$alpha))))
rownames(front) <- NULL
front$greedy_fine  <- vapply(front$alpha_max, function(a) gf$index[best_within(gf, a)], numeric(1))
front$greedy_bench <- vapply(front$alpha_max, function(a) gb$index[best_within(gb, a)], numeric(1))
front$seeds_above_fine  <- vapply(seq_len(nrow(front)), function(i)
  sum(fr$index[fr$alpha_max == front$alpha_max[i]] > front$greedy_fine[i]), integer(1))
front$seeds_above_bench <- vapply(seq_len(nrow(front)), function(i)
  sum(fr$index[fr$alpha_max == front$alpha_max[i]] > front$greedy_bench[i]), integer(1))
over <- fr$alpha - fr$alpha_max                        # > 0: the soft constraint is violated
n_within <- sum(over <= 0)
# the claim of the introduction: the DE's mean is below the best feasible greedy of the fine grid
stopifnot(all(front$DE_mean < front$greedy_fine))

#' 
## -----------------------------------------------------------------------------
#| label: fig-combinatorial-frontier
#| fig-cap: "Everything together at book scale (n = 60, N = 625, simulation seed 1). Red: the constrained DE, one point per seed (10 seeds per budget, `NP` = 100, `itermax` = 180, 18,000 evaluations) and the mean per budget joined by a line. Blue dots: the 60 plans of the greedy sweep (not joined: no plan exists between them). Grey circles, dashed: the continuous relaxation of @sec-relaxation, one point per multiplier, joined by chords that lie below the continuous frontier. Triangle: the Lagrangian bound of @eq-ocs-bound at the 1% budget (dotted vertical line). The height of a relaxation point bounds only plans at least as diverse as that point; the triangle bounds every plan inside the budget."
#| fig-alt: "Mean index against diversity loss: red DE points near the greedy cloud but mostly below it, a grey dashed relaxation curve above both, and a triangle at the 1 percent budget above all."
plot(NA, xlab = "gene diversity loss, alpha (%)", ylab = "mean index (s.d.)",
     xlim = 100 * range(c(fr$alpha, gf$alpha, a_relax)),
     ylim = range(c(fr$index, gf$index, relax[, "index"], as.numeric(bound))))
grid()                                   # first, so that it does not cover the reference lines
lines(sort(a_relax) * 100, relax[order(a_relax), "index"], type = "b", pch = 1,
      lty = 2, col = "grey55", cex = 0.7)
points(gf$alpha * 100, gf$index, pch = 19, cex = 0.5, col = "#1f5f8b")
points(fr$alpha * 100, fr$index, pch = 19, cex = 0.5, col = "#b2182b66")
lines(front$alpha_mean * 100, front$DE_mean, type = "b", pch = 19, lwd = 2, col = "#b2182b")
points(alpha_max * 100, as.numeric(bound), pch = 2, cex = 1.4, lwd = 2)
abline(v = 0, lty = 3); abline(v = alpha_max * 100, lty = 3)
legend("bottomright",
       c("constrained DE (mean, and seeds)", "greedy sweep, 60 plans",
         "continuous relaxation", "Lagrangian bound at 1%"),
       col = c("#b2182b", "#1f5f8b", "grey55", "black"), pch = c(19, 19, 1, 2),
       lty = c(1, NA, 2, NA), lwd = c(2, 1, 1, 1), bty = "n", cex = 0.8)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-frontier
#| echo: false
#| tbl-colwidths: [10, 10, 9, 9, 9, 13, 13, 13, 14]
#| tbl-cap: "The DE (`NP` = 100, `itermax` = 180, 18,000 evaluations) against the best feasible greedy plan at five budgets, book scale (@fig-combinatorial-frontier). Columns: the budget $\\alpha_{\\max}$; the DE's mean index over 10 seeds, its standard deviation, minimum and maximum; the best greedy plan whose own $\\alpha \\le \\alpha_{\\max}$, on the 60-value grid and on the 20-value benchmark grid; the number of the 10 seeds whose DE plan is above each."
knitr::kable(fmt(front[, c("alpha_max", "DE_mean", "DE_sd", "DE_min", "DE_max",
                           "greedy_fine", "greedy_bench",
                           "seeds_above_fine", "seeds_above_bench")], 4),
             row.names = FALSE,
             col.names = c("alpha_max", "DE mean", "DE s.d.", "DE min", "DE max",
                           "greedy, 60 values", "greedy, 20 values",
                           "seeds above 60", "seeds above 20"))

#' 
#' Three things to read, in this order.
#' 
#' **The constraint does its job, softly.** In `r n_within` of `r nrow(fr)` runs the DE
#' plan's $\alpha$ is within its budget; the other `r nrow(fr) - n_within` exceed it by
#' at most `r fmt(100 * max(over), 4)` percentage points, which the penalty prices at
#' `r fmt(1000 * max(over), 3)` index units at most -- the constraint is a penalty, as the
#' procedure above says, and the returned plan has to be checked. The mean realised
#' $\alpha$ is `r paste(fmt(100 * front$alpha_mean, 2), collapse = ", ")`% for budgets
#' `r paste(100 * front$alpha_max, collapse = ", ")`%: the optimiser spends nearly the
#' diversity it was allowed and no more. A plan that lands far inside its budget has
#' not been constrained by it, and whatever else is limiting it -- the cap, the
#' penalty scale, an unconverged search -- has to be identified before the frontier
#' is read as a price list.
#' 
#' **The comparison against greedy depends on the greedy grid.** Result: against
#' the best feasible plan of the 60-value grid the DE's mean is lower at all
#' `r nrow(front)` budgets, by
#' `r paste(fmt(front$greedy_fine - front$DE_mean, 3), collapse = ", ")` index units
#' from the smallest to the largest budget, and
#' `r sum(front$seeds_above_fine)` of the `r nrow(fr)` DE runs are above it. Against
#' the 20-value benchmark grid the DE's mean is above the greedy at
#' `r sum(front$DE_mean > front$greedy_bench)` of the `r nrow(front)` budgets, with
#' `r sum(front$seeds_above_bench)` of `r nrow(fr)` runs above it; there the greedy has no point
#' near the budget (between two consecutive values of $\omega$ the sweep steps over the whole interval, and
#' the best *feasible* plan is one from far inside it). Interpretation: the count of
#' budgets at which the DE is ahead depends on the greedy grid (it is ahead of the
#' 20-value grid at some budgets and behind the 60-value grid at all five), so a count
#' of budgets won is not a property of greedy or of the DE. At this scale, on this
#' dataset, with `sel_de()` and its default warm start at `r ev(ev_front)`
#' evaluations, the measurements do not show that the DE yields a better plan than a
#' fine greedy sweep; @sec-combinatorial-grid repeats the comparison against sweeps of
#' 500 and of 5,000 values at all five budgets. That statement is about that
#' evaluation budget: at the 1% budget the mean DE index passes the 60-value plan at
#' `r ev(de_cfg$evaluations[2])` evaluations (@sec-combinatorial-budget) and does not
#' pass a denser sweep's (@sec-combinatorial-grid), and the other four diversity
#' budgets were not run above `r ev(ev_front)`. The 10 seeds give the DE side a
#' measured spread (standard deviation
#' `r paste(fmt(front$DE_sd, 3), collapse = ", ")` across the five budgets); the greedy
#' side has none because it is deterministic; the number of values of the sweep is a
#' tuning choice that moves the verdict and is measured in @sec-combinatorial-grid; and
#' this is one dataset and one simulation seed, not measured at another scale.
#' 
#' **The dashed curve is the relaxation; the triangle is the bound.**
#' Each grey point is the index maximiser of the continuous problem at its own
#' diversity, so by weak duality (@eq-ocs-weak) it bounds every discrete plan *at
#' least as diverse as itself*. What does not follow is a bound for a plan that
#' spends the whole budget when the point lies strictly inside it
#' (@sec-relaxation, statement 3): there the height of the point depends on the
#' grid of $\lambda$. In this run the highest relaxation point inside the 1% budget
#' is `r fmt(max(relax[a_relax <= alpha_max, "index"]), 3)`, below the best feasible
#' greedy plan (`r fmt(mean_index(best_fine, ctx), 3)`), and the bound
#' (`r fmt(as.numeric(bound), 3)`) lies above both; @sec-relaxation shows how this
#' height moves with the grid, and @sec-bound shows that the construction "best
#' relaxation point inside the budget" is not a bound. The vertical distance to the
#' bound at $\alpha_{\max}$ is what @sec-advanced spends its effort on.
#' 
#' ### The comparator's grid {#sec-combinatorial-grid}
#' 
#' Every comparison above sets the DE against the best feasible plan of a greedy
#' sweep over $\omega$, and the sweep has one free parameter that the chapter has so
#' far treated as a given: the number of values. The 60 values of the fine grid lie
#' between $10^{-6}$ and $10^{-1}$, which brackets the transition (the `window-ends`
#' chunk); how many values to put in that range was a choice. `sel_greedy()` is
#' deterministic, so a denser sweep needs no seed. The chunk sweeps the same range
#' at 60, 500 and 5,000 log-spaced values (the 60-value sweep is the fine grid, which
#' the chunk asserts), takes the best plan of each whose own $\alpha \le
#' \alpha_{\max}$, and sets them against the DE runs of @sec-combinatorial-budget and @sec-combinatorial-frontier
#' (@tbl-combinatorial-grid-1 at the 1% budget, @tbl-combinatorial-grid-2 seed by seed,
#' @tbl-combinatorial-grid-5 at the five budgets).
#' 
## -----------------------------------------------------------------------------
#| label: grid-density
timed_sweep <- function(ws) {
  t0 <- proc.time()[["elapsed"]]
  g <- sweep(ws)
  g[["secs"]] <- proc.time()[["elapsed"]] - t0
  g
}
dense <- lapply(c(`60` = 60, `500` = 500, `5000` = 5000), function(K)
  timed_sweep(10^seq(-6, -1, length.out = K)))
stopifnot(isTRUE(all.equal(dense[["60"]][["index"]], gf$index)))
at_budget <- function(g, a) { j <- best_within(g, a); c(index = g$index[j], alpha = g$alpha[j]) }
dg1 <- t(vapply(dense, at_budget, numeric(2), a = alpha_max))     # one row per K, 1% budget
dg_secs <- vapply(dense, function(g) g[["secs"]], numeric(1))
stopifnot(all(dg1[, "index"] < as.numeric(bound)))                # a plan cannot pass the bound
# the DE, 1% budget: the three configurations of the budget table, seeds 1 to 10
de_rows <- lapply(seq_len(nrow(de_cfg)), function(i) bud[bud$config == de_cfg$label[i], ])
tab_g1 <- rbind(
  data.frame(comparator = paste0("greedy sweep, ", names(dense), " values"),
             index = dg1[, "index"], `alpha %` = 100 * dg1[, "alpha"],
             `unused budget (pp)` = 100 * (alpha_max - dg1[, "alpha"]),
             `over budget` = 0L, seconds = dg_secs, check.names = FALSE),
  do.call(rbind, lapply(seq_along(de_rows), function(i) {
    d <- de_rows[[i]]
    data.frame(comparator = paste0("DE, ", ev(de_cfg$evaluations[i]), " evaluations, mean of 10"),
               index = mean(d$index), `alpha %` = 100 * mean(d$alpha),
               `unused budget (pp)` = 100 * (alpha_max - mean(d$alpha)),
               `over budget` = sum(d$alpha > alpha_max), seconds = mean(d$secs),
               check.names = FALSE)
  })))
de_vs <- do.call(rbind, lapply(seq_along(de_rows), function(i) {
  d <- de_rows[[i]]
  data.frame(evaluations = ev(de_cfg$evaluations[i]), `mean index` = mean(d$index),
             sd = sd(d$index),
             setNames(as.list(mean(d$index) - dg1[, "index"]),
                      paste0("minus ", names(dense), "-value")),
             setNames(as.list(vapply(dg1[, "index"], function(b) sum(d$index > b), 1L)),
                      paste0("seeds above ", names(dense), "-value")),
             check.names = FALSE)
}))
# the five budgets of the frontier, DE at 18,000 evaluations
stopifnot(isTRUE(all.equal(front$alpha_max, alphas)))
g5 <- vapply(dense, function(g) vapply(alphas, function(a) g$index[best_within(g, a)], numeric(1)),
             numeric(length(alphas)))
tab_g5 <- data.frame(alpha_max = alphas, `DE mean` = front$DE_mean,
                     `greedy, 60` = g5[, "60"], `greedy, 500` = g5[, "500"],
                     `greedy, 5000` = g5[, "5000"],
                     `seeds above the 5000-value plan` = vapply(seq_along(alphas), function(i)
                       sum(fr$index[fr$alpha_max == alphas[i]] > g5[i, "5000"]), 1L),
                     check.names = FALSE)
# the readings of the text below
# The sign of the 500-value difference at 600,000 evaluations is a tie of order 1e-5
# and the times are machine-dependent: neither is asserted; both are printed below.
stopifnot(all(de_vs[, "minus 5000-value"] < 0),
          all(de_vs[["minus 500-value"]][1:2] < 0),
          de_vs[["minus 60-value"]][2:3] > 0,
          all(tab_g5[["DE mean"]] < tab_g5[["greedy, 5000"]]),
          all(diff(dg1[, "index"]) > 0))
# budget left unspent by the 5,000-value sweep at each of the five budgets (percentage points)
unused5 <- 100 * (alphas - vapply(alphas, function(a)
  dense[["5000"]]$alpha[best_within(dense[["5000"]], a)], numeric(1)))
stopifnot(all(unused5 >= 0))
dir500 <- if (de_vs[["minus 500-value"]][3] < 0) "below" else "above"
# a tie when the difference is within one standard error of the 10-seed mean
tie500 <- abs(de_vs[["minus 500-value"]][3]) < de_vs[["sd"]][3] / sqrt(10)
t_de_min <- min(tab_g1$seconds[4:6])

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-grid-1
#| echo: false
#| tbl-colwidths: [38, 10, 10, 16, 13, 13]
#| tbl-cap: "The 1% budget, book scale: best feasible plan of a greedy sweep over 60, 500 and 5,000 log-spaced values of omega in $10^{-6}$ to $10^{-1}$, against the DE at its three evaluation budgets (mean of seeds 1 to 10). Columns: the comparator; mean index; $\\alpha$ in percent (the mean over seeds for the DE); the budget left unspent, 1% minus that $\\alpha$, in percentage points; the number of the plans over budget (0 for a greedy plan, which is the best *feasible* one); seconds (wall-clock on this machine; the sweep time is for the whole sweep)."
knitr::kable(fmt(tab_g1, 4), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-grid-2
#| echo: false
#| tbl-colwidths: [10, 10, 8, 12, 12, 12, 12, 12, 12]
#| tbl-cap: "The DE at the 1% budget against the best feasible plan of each sweep. Columns: nominal evaluations; the DE's mean index and standard deviation over seeds 1 to 10; its mean minus the best feasible plan of the 60-, 500- and 5,000-value sweep, in index standard deviations; the number of the 10 seeds above each. A seed's plan over budget is counted as it stands."
knitr::kable(fmt(de_vs, 4), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-grid-5
#| echo: false
#| tbl-colwidths: [12, 12, 15, 15, 16, 30]
#| tbl-cap: "The five budgets of the frontier: the DE (`NP` = 100, `itermax` = 180, 18,000 evaluations, 10 seeds) against the best feasible plan of the 60-, 500- and 5,000-value sweeps; the last column is the number of the 10 seeds above the 5,000-value plan."
knitr::kable(fmt(tab_g5, 4), row.names = FALSE)

#' 
#' *Result.* At the 1% budget the best feasible plan of the sweep has index
#' `r fmt(dg1["60", "index"], 4)`, `r fmt(dg1["500", "index"], 4)` and
#' `r fmt(dg1["5000", "index"], 4)` for 60, 500 and 5,000 values, spending
#' `r fmt(100 * dg1["60", "alpha"], 3)`%, `r fmt(100 * dg1["500", "alpha"], 3)`% and
#' `r fmt(100 * dg1["5000", "alpha"], 3)`% of $\alpha$ against the budget of
#' `r 100 * alpha_max`%; the sweeps took `r fmt(dg_secs[["60"]], 2)`,
#' `r fmt(dg_secs[["500"]], 2)` and `r fmt(dg_secs[["5000"]], 2)` seconds on this
#' machine, against `r fmt(tab_g1$seconds[4], 1)`, `r fmt(tab_g1$seconds[5], 1)` and
#' `r fmt(tab_g1$seconds[6], 1)` for a DE run at the three budgets. Densifying from 60 to
#' 500 values raises the best feasible index by
#' `r fmt(dg1["500", "index"] - dg1["60", "index"], 3)` index standard deviations and
#' from 60 to 5,000 by `r fmt(dg1["5000", "index"] - dg1["60", "index"], 3)`
#' (differences of the index, as elsewhere in this chapter). The DE's mean at
#' `r ev(de_cfg$evaluations[2])` evaluations is above the 60-value plan by
#' `r fmt(de_vs[["minus 60-value"]][2], 3)`, below the 500-value plan by
#' `r fmt(-de_vs[["minus 500-value"]][2], 3)` and below the 5,000-value plan by
#' `r fmt(-de_vs[["minus 5000-value"]][2], 3)`; at `r ev(de_cfg$evaluations[3])`
#' evaluations it is above the 60-value plan by `r fmt(de_vs[["minus 60-value"]][3], 3)`,
#' `r dir500` the 500-value plan by `r format(abs(de_vs[["minus 500-value"]][3]), scientific = FALSE, digits = 2)`
#' (`r de_vs[["seeds above 500-value"]][3]` of the 10 seeds are above that plan) and is
#' below the 5,000-value plan by `r fmt(-de_vs[["minus 5000-value"]][3], 3)`, which is
#' `r fmt(-de_vs[["minus 5000-value"]][3] / de_vs$sd[3], 0)` times the DE's own seed
#' standard deviation at that budget (`r fmt(de_vs$sd[3], 4)`). The DE's mean realised
#' $\alpha$ at the three budgets is
#' `r paste(fmt(tab_g1[["alpha %"]][4:6], 3), collapse = ", ")`%, with
#' `r paste(tab_g1[["over budget"]][4:6], collapse = ", ")` of 10 plans over budget, against
#' `r fmt(100 * dg1["5000", "alpha"], 3)`% for the 5,000-value sweep. At
#' `r ev(ev_front)` evaluations (the five budgets of @tbl-combinatorial-grid-5) the DE's
#' mean is below the best feasible plan of the 5,000-value sweep at
#' `r sum(tab_g5[["DE mean"]] < tab_g5[["greedy, 5000"]])` of the 5 budgets, and the
#' 5,000-value plan exceeds the 60-value plan by `r fmt(min(g5[, "5000"] - g5[, "60"]), 3)`
#' to `r fmt(max(g5[, "5000"] - g5[, "60"]), 3)` across the budgets.
#' 
#' *Interpretation, and what limits it.* At the 1% budget the sign of the comparison
#' between the DE and greedy depends on the number of values of the sweep, and the
#' effect of that number (`r fmt(dg1["500", "index"] - dg1["60", "index"], 3)` to
#' `r fmt(dg1["5000", "index"] - dg1["60", "index"], 3)`) is as large as or larger than
#' the margin by which the DE passes the 60-value plan at
#' `r ev(de_cfg$evaluations[2])` evaluations
#' (`r fmt(de_vs[["minus 60-value"]][2], 3)`) and comparable to it at
#' `r ev(de_cfg$evaluations[3])` (`r fmt(de_vs[["minus 60-value"]][3], 3)`). "The DE
#' passes the best feasible greedy plan" is therefore a property of a 60-value
#' comparator and not of greedy: a sweep of 500 values, which took `r fmt(dg_secs[["500"]], 2)` s against
#' `r fmt(t_de_min, 2)` s for the shortest DE run, is within
#' `r format(abs(de_vs[["minus 500-value"]][3]), scientific = FALSE, digits = 2)` of the
#' DE's mean at the printed default, and a sweep of 5,000 values, which took `r fmt(dg_secs[["5000"]], 2)` s against
#' `r fmt(tab_g1$seconds[6], 2)` s for the DE at the printed default, is above the DE's mean at every budget run. Whether the interface
#' of the DE (the budget as an argument) is an advantage is tested by the same
#' table and not supported at this budget: a 5,000-value sweep
#' spent `r fmt(100 * dg1["5000", "alpha"], 3)`% of $\alpha$ against the budget of 1%, and at the five budgets
#' of @tbl-combinatorial-grid-5 it left `r fmt(min(unused5), 3)` to `r fmt(max(unused5), 3)`
#' percentage points unspent (at the 1% budget the 60- and 500-value sweeps leave
#' `r fmt(tab_g1[["unused budget (pp)"]][1], 3)` and `r fmt(tab_g1[["unused budget (pp)"]][2], 3)`;
#' a finer grid shrinks the empty $\alpha$ intervals of @sec-combinatorial-greedy without removing
#' them, and the budgets other than 1% were measured only at 5,000 values), so, on this dataset and for these budgets, asking for a budget is not by itself a
#' property that only the DE has; the DE takes $\alpha_{\max}$ as its argument, and that is a
#' convenience whose worth in index these measurements do not show. What limits this:
#' the DE was not run above `r ev(de_cfg$evaluations[3])` evaluations, so where, if
#' anywhere, it would cross a dense sweep is not known; a DE seeded with the best plan
#' of the dense sweep cannot return less than that plan (@sec-combinatorial-warm) and was not run; the comparison at 500 and 5,000 values is at the 1% budget
#' for the three DE budgets and at `r ev(ev_front)` evaluations for the five budgets;
#' the dense sweep is itself a heuristic, `r fmt(100 * (as.numeric(bound) - dg1["5000", "index"]) / as.numeric(bound), 1)`%
#' below the bound of @sec-combinatorial-bound (a gap against a bound whose stalling
#' flag is TRUE); the sweep range $10^{-6}$ to $10^{-1}$ was read off this dataset; and
#' this is one dataset and one simulation seed.
#' 
#' ## Which strategy to use {#sec-combinatorial-strategy}
#' 
#' Two of the strategies have a benchmark with a cap and a budget together, at two
#' scales, in the file of @sec-advanced. It is read here on its capped rows, with
#' the dispersion it carries (@tbl-combinatorial-capped); the cost of an
#' $N_{e,\text{par}}$ floor follows (@tbl-combinatorial-floor), and
#' @tbl-combinatorial-strategy sets the strategies against the situations they serve.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-capped
#| echo: false
#| tbl-cap: "The capped rows of `search_benchmark.csv` (3 seeds per method and scale; regenerated by `regenerate.R search`), budget $\\alpha_{\\max}$ = 1%, at the benchmark book and production scales and caps named in the Scale paragraph of this chapter. Columns: scale; method; mean index; standard deviation over seeds; $\\alpha$ in percent; maximum uses of one line; mean seconds. `greedy_cap` needs the $N \\times N$ matrix `f`. A standard deviation of 0 means the three seeds returned the same plan value. The cap of the benchmark book scale is not the cap of this chapter's capped truncation."
caps <- c("greedy_cap", "ocs_round_cap", "tempering_cap", "de_hybrid_cap", "de_lines_cap")
tab <- do.call(rbind, lapply(c("book", "production"), function(sc)
  do.call(rbind, lapply(caps, function(m) data.frame(
    scale = sc, method = m, index = bmean(sc, m), `sd over seeds` = sd(bv(sc, m)),
    `alpha %` = 100 * bmean(sc, m, "alpha"), `max uses` = bmean(sc, m, "max_line"),
    seconds = bmean(sc, m, "secs"), check.names = FALSE)))))
knitr::kable(fmt(tab, 4), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: capped-numbers
#| include: false
idx_prod <- vapply(caps, bmean, numeric(1), scale = "production")
alpha_prod <- 100 * vapply(caps, bmean, numeric(1), scale = "production", col = "alpha")
sd_prod <- vapply(caps, function(m) sd(bv("production", m)), numeric(1))
sd_book <- vapply(caps, function(m) sd(bv("book", m)), numeric(1))
stopifnot(all(sd_prod == 0), all(sd_book == 0))   # sd 0 in every capped cell (the text says so)
same4 <- function(m1, m2, col) isTRUE(all.equal(round(bmean("book", m1, col), 4),
                                                 round(bmean("book", m2, col), 4)))
stopifnot(same4("de_hybrid_cap", "tempering_cap", "index"),
          same4("de_hybrid_cap", "tempering_cap", "alpha"),
          same4("de_lines_cap", "ocs_round_cap", "index"),
          same4("de_lines_cap", "ocs_round_cap", "alpha"))
f_gib <- bs["production", "N"]^2 * 8 / 2^30

#' 
#' *Result.* At the benchmark production scale the five capped routes return
#' `r fmt(min(idx_prod), 4)` to `r fmt(max(idx_prod), 4)`, a spread of
#' `r sprintf("%.4f", max(idx_prod) - min(idx_prod))` with a seed standard deviation of 0
#' in every route, and $\alpha$ of
#' `r fmt(min(alpha_prod), 2)` to `r fmt(max(alpha_prod), 2)`% against a budget of 1%.
#' The cap binds there (`max uses` equals the cap) and the budget does not. At the
#' benchmark book scale the capped routes reach `r fmt(min(tab$index[tab$scale == "book"]), 3)`
#' to `r fmt(max(tab$index[tab$scale == "book"]), 3)` with $\alpha$ near the budget
#' (`r fmt(min(tab[["alpha %"]][tab$scale == "book"]), 2)` to
#' `r fmt(max(tab[["alpha %"]][tab$scale == "book"]), 2)`%); `de_hybrid_cap` returns the
#' `tempering_cap` row and `de_lines_cap` the `ocs_round_cap` row to the four decimals of
#' @tbl-combinatorial-capped, in index and in $\alpha$ (at the book scale those agreements are
#' agreements with the DE's starting plan, chunk `capped-seeds` above). `greedy_cap` needs the
#' $N \times N$ matrix, which at $N =$ `r format(bs["production", "N"], big.mark = ",")` is
#' `r fmt(f_gib, 3)` GiB in double precision.
#' *Interpretation:* at the production scale the difference between capped routes is
#' `r sprintf("%.4f", max(idx_prod) - min(idx_prod))` with no seed spread to judge it by, a
#' tie, and with the budget slack the capped problem there is a cap-only problem, so
#' the routes are ranked by cost and memory and not by index (and the DE rows there
#' are probably their starting plans, a hypothesis at that scale: the production half of
#' the file was not rerun here); at the book scale the routes differ in index by more
#' than that, and @tbl-combinatorial-capped does not rank them beyond reading it. Timings of a few milliseconds are means of 3 single calls and do not
#' separate `greedy_cap` from `ocs_round_cap` at the book scale. All of this is one
#' simulated dataset per scale and three seeds.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-floor
#| tbl-colwidths: [12, 12, 38, 38]
#| tbl-cap: "Plans of the 20-value benchmark grid of omega (`sel_greedy()`, book scale, $n$ = 60) that meet the 1% budget and an $N_{e,\\text{par}}$ floor. Columns: the per-line cap `max_use` of the sweep (none, the default cap of `sel_truncation_cap()`, or the cap of the benchmark book scale of @sec-advanced); the floor on $N_{e,\\text{par}}$ (0: no floor); the number of the 20 plans whose own $\\alpha$ is within 1% and whose $N_{e,\\text{par}}$ is at least the floor; the best mean index among them, in index standard deviations (NA: none). Rows that differ only by the floor give its cost."
# An N_e,par floor is a filter on returned plans, not a reason for a route. The
# sweeps are over the 20-value benchmark grid, 1% budget, with and without the
# default cap of this chapter's capped truncation (cap_d) and with the cap of the
# benchmark of @sec-advanced (cap_5 = ceiling(4 n / L), the one of
# @sec-defast-restrictions).
cap_d <- ceiling(2 * n_sel / ctx$n_lines) + 1
cap_5 <- ceiling(4 * n_sel / ctx$n_lines)
floor_tab <- do.call(rbind, lapply(list(`no cap` = NULL, `cap` = cap_d, `cap 5` = cap_5), function(mu) {
  gp <- lapply(grid_bench, function(w) sel_greedy(ctx, n_sel, w = w, max_use = mu))
  d <- data.frame(index = vapply(gp, mean_index, numeric(1), ctx = ctx),
                  alpha = vapply(gp, alpha_loss, numeric(1), ctx = ctx, gd_ref = null$gd_ref),
                  Ne = vapply(gp, ne_parents, numeric(1), ctx = ctx))
  do.call(rbind, lapply(c(0, 25, 30, 35), function(fl) {   # floor 0 = no floor
    m <- d$alpha <= alpha_max & d$Ne >= fl
    data.frame(cap = if (is.null(mu)) "none" else as.character(mu), floor = fl,
               `plans meeting budget and floor` = sum(m),
               `best index among them` = if (any(m)) max(d$index[m]) else NA_real_,
               check.names = FALSE)
  }))
}))
rownames(floor_tab) <- NULL
ne_trunc <- ne_parents(sels[["truncation"]], ctx)
knitr::kable(fmt(floor_tab, 4), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: ls-vs-de
#| include: false
# From search_benchmark.csv (3 seeds per method and scale; regenerate.R search):
# the local search against sel_de(), uncapped, at the two benchmark scales.
ls_de <- sapply(c("book", "production"), function(sc)
  c(anneal = bmean(sc, "anneal"), hill = bmean(sc, "hill"),
    de_hybrid = bmean(sc, "de_hybrid")))
stopifnot(all(vapply(1:2, function(j)
  all(ls_de[c("anneal", "hill"), j] > ls_de["de_hybrid", j]), logical(1))))

#' 
## -----------------------------------------------------------------------------
#| label: ne-par-floor-numbers
#| include: false
ft <- function(cp, fl, col) floor_tab[[col]][floor_tab$cap == cp & floor_tab$floor == fl]
cap_chr <- as.character(cap_d)
cap5_chr <- as.character(cap_5)
# ties between the rows of floor_tab and the readings of the text below
stopifnot(isTRUE(all.equal(ft("none", 0, "best index among them"), i_best(gb))),
          ft("none", 30, "best index among them") < ft("none", 0, "best index among them"),  # uncapped: floor 30 binds
          ft(cap_chr, 25, "plans meeting budget and floor") == ft(cap_chr, 0, "plans meeting budget and floor"),
          ft(cap_chr, 30, "plans meeting budget and floor") == ft(cap_chr, 0, "plans meeting budget and floor"),
          isTRUE(all.equal(ft(cap_chr, 25, "best index among them"), ft(cap_chr, 0, "best index among them"))),
          isTRUE(all.equal(ft(cap_chr, 30, "best index among them"), ft(cap_chr, 0, "best index among them"))),
          ft(cap_chr, 35, "plans meeting budget and floor") < ft(cap_chr, 0, "plans meeting budget and floor"),
          ft(cap_chr, 35, "best index among them") < ft(cap_chr, 0, "best index among them"),
          cap_5 != cap_d,
          # the floor of 30 binds under the larger cap (the situation of @sec-defast-restrictions)
          ft(cap5_chr, 30, "plans meeting budget and floor") < ft(cap5_chr, 0, "plans meeting budget and floor"),
          ft(cap5_chr, 30, "best index among them") < ft(cap5_chr, 0, "best index among them"))

#' 
#' *Result* (@tbl-combinatorial-floor, the 20-value benchmark grid, 1% budget; floor 0
#' is no floor). The truncation plan has $N_{e,\text{par}} =$ `r fmt(ne_trunc, 1)`. With no
#' floor, `r ft("none", 0, "plans meeting budget and floor")` uncapped and
#' `r ft(cap_chr, 0, "plans meeting budget and floor")` capped plans (cap
#' `r cap_d`) of the 20 meet the budget, the best at index
#' `r fmt(ft("none", 0, "best index among them"), 3)` uncapped (equal to the best feasible plan of the benchmark
#' grid of the greedy sweeps above, asserted) and `r fmt(ft(cap_chr, 0, "best index among them"), 3)` capped. A floor of 30 is
#' met within the budget by `r ft("none", 30, "plans meeting budget and floor")` uncapped
#' plans, the best at index `r fmt(ft("none", 30, "best index among them"), 3)`, and by
#' `r ft(cap_chr, 30, "plans meeting budget and floor")` capped plans, the best at index
#' `r fmt(ft(cap_chr, 30, "best index among them"), 3)`; a floor of 25 is met by
#' `r ft(cap_chr, 25, "plans meeting budget and floor")` capped plans, the best at
#' `r fmt(ft(cap_chr, 25, "best index among them"), 3)`. A floor of 35 is met by
#' `r ft("none", 35, "plans meeting budget and floor")` uncapped plans and
#' `r ft(cap_chr, 35, "plans meeting budget and floor")` capped plans, the best capped at
#' `r fmt(ft(cap_chr, 35, "best index among them"), 3)`.
#' *Interpretation, and what limits it.* A floor is a filter on the plans a sweep
#' returns (one call to `ne_parents()`), so a restriction that the greedy move does not
#' enforce does not rule the cheap routes out. Its cost in index is read from the pair
#' of rows that differ only by the floor. Uncapped, a floor of 30 takes the best plan
#' from `r fmt(ft("none", 0, "best index among them"), 3)` to
#' `r fmt(ft("none", 30, "best index among them"), 3)`. Under the cap of `r cap_d` the floors of 25
#' and of 30 cost nothing in this chunk, because every capped plan within the budget
#' already meets them (the best capped plan is `r fmt(ft(cap_chr, 0, "best index among them"), 3)`
#' with or without them, asserted); only the floor of 35 binds, at
#' `r fmt(ft(cap_chr, 35, "best index among them"), 3)`. The difference between
#' `r fmt(ft("none", 0, "best index among them"), 3)` and
#' `r fmt(ft(cap_chr, 0, "best index among them"), 3)` is the cost of the cap, not of a
#' floor. Whether a floor binds depends on the cap: under the cap of `r cap_5` (the cap of
#' the benchmark of @sec-advanced, as in @sec-defast-restrictions) the floor of 30 is
#' met within the budget by `r ft(cap5_chr, 30, "plans meeting budget and floor")` of the
#' `r ft(cap5_chr, 0, "plans meeting budget and floor")` plans that meet the budget, the
#' best at index `r fmt(ft(cap5_chr, 30, "best index among them"), 3)` against
#' `r fmt(ft(cap5_chr, 0, "best index among them"), 3)` with no floor; the count and the
#' index of the plans meeting the floor are those @sec-defast-restrictions prints for the
#' same grid, cap and floor (it does not print the no-floor value). @sec-defast-restrictions measured the one route that has a floor
#' argument, `sel_de_fast()`, returning a plan below a floor of 30 that binds there
#' (one instance, one seed per floor, 30,000 and 150,000 evaluations). Here the floors
#' and the cap are chosen by me and are not a programme's, the plans are those of a
#' 20-value grid and not optima for the floor, and it is one dataset.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-combinatorial-strategy
#| echo: false
#| tbl-colwidths: [24, 76]
#| tbl-cap: "Which strategy for which situation. The rows run from cheapest to most expensive; the evidence for the last rows is @tbl-combinatorial-capped, @tbl-combinatorial-frontier, @tbl-combinatorial-warm, @tbl-combinatorial-budget, @tbl-combinatorial-budget-position, @tbl-combinatorial-grid-1 and @tbl-combinatorial-floor."
knitr::kable(data.frame(
  Situation = c("The constraint is inactive ($\\alpha_{\\max} \\ge \\alpha_{\\text{trunc}}$)",
                "A per-line cap already meets the constraint",
                "One-off analysis, small candidate set, any budget",
                "A cap and a budget, large candidate set",
                "An $N_{e,\\text{par}}$ floor",
                "A budget the $\\omega$ grid steps over"),
  Use = c("truncation -- nothing to optimise",
          "`sel_truncation_cap()` -- no matrix needed",
          "`sel_greedy()` swept over $\\omega$ on a grid that starts well below the crossover and ends above the weight from which the plan is truncation; the fine grid, not round numbers, and denser when the budget matters (@sec-combinatorial-grid)",
          "`sel_greedy(max_use = cap)` swept over $\\omega$; at the benchmark production scale the capped routes tie on index and differ in cost",
          paste0("a filter on the plans of a capped `sel_greedy()` sweep, with `ne_parents()` (@tbl-combinatorial-floor: ",
                 ft(cap_chr, 30, "plans meeting budget and floor"), " of the 20 plans meet the 1% budget and a floor of 30 under a cap of ", cap_d,
                 ", the best at index ", fmt(ft(cap_chr, 30, "best index among them"), 3),
                 ", the same as with no floor: the floor is slack under that cap, and a floor of 35 binds at ", fmt(ft(cap_chr, 35, "best index among them"), 3),
                 "; whether a floor binds depends on the cap: with no cap a floor of 30 takes the best plan from ",
                 fmt(ft("none", 0, "best index among them"), 3), " to ", fmt(ft("none", 30, "best index among them"), 3),
                 ", and under a cap of ", cap_5, " it leaves ", ft(cap5_chr, 30, "plans meeting budget and floor"), " of ",
                 ft(cap5_chr, 0, "plans meeting budget and floor"), " plans, the best at ", fmt(ft(cap5_chr, 30, "best index among them"), 3),
                 " against ", fmt(ft(cap5_chr, 0, "best index among them"), 3), "). `sel_de_fast()` has a floor argument; in the one instance of @sec-defast-restrictions it returned a plan below a floor of 30 that binds"),
          paste0("a denser `sel_greedy()` sweep first: at the 1% budget a ", format(as.numeric(names(dense)[3]), big.mark = ","), "-value sweep reached index ",
                 fmt(dg1["5000", "index"], 3), " in ", fmt(dg_secs[["5000"]], 1),
                 " s, above the mean of `sel_de()` at every budget run, up to ", ev(de_cfg$evaluations[3]),
                 " evaluations (@sec-combinatorial-grid). If an optimiser parameterised by the budget is wanted, try `sel_local_search()` (@sec-localsearch, @sec-advanced-lsvsde) before the DE: in `search_benchmark.csv` annealing and hill-climbing reached ",
                 fmt(ls_de["anneal", "book"], 3), " and ", fmt(ls_de["hill", "book"], 3), " against ",
                 fmt(ls_de["de_hybrid", "book"], 3), " for `sel_de()` at the benchmark book scale, and ",
                 fmt(ls_de["anneal", "production"], 3), " and ", fmt(ls_de["hill", "production"], 3), " against ",
                 fmt(ls_de["de_hybrid", "production"], 3), " at the benchmark production scale (3 seeds). `sel_de()` at the 1% budget was below the 60-value sweep at ",
                 ev(ev_front), " to ", ev(de_cfg$evaluations[1]), " evaluations and above it at ",
                 ev(de_cfg$evaluations[2]), " and at the default ", ev(de_cfg$evaluations[3]),
                 " (@tbl-combinatorial-budget and @tbl-combinatorial-budget-position); it was below the 500-value sweep at the two smaller budgets and, at ", ev(de_cfg$evaluations[3]),
                 ", ", dir500, " it by ", format(abs(de_vs[["minus 500-value"]][3]), scientific = FALSE, digits = 2), " index standard deviations (",
                 de_vs[["seeds above 500-value"]][3], " of the 10 seeds above it; seed standard deviation ",
                 fmt(de_vs[["sd"]][3], 4), if (tie500) ", so a tie within Monte Carlo error" else ", so a difference larger than one standard error of the 10-seed mean",
                 "), and below the 5,000-value sweep at all three; the other four diversity budgets were run at ", ev(ev_front),
                 " evaluations only. Seeding it with the best greedy plan improved on that plan at ",
                 ev(de_cfg$evaluations[1]), " evaluations, 1% budget only")),
  check.names = FALSE), escape = FALSE)

#' 
#' As an order of operations at the end of a cycle:
#' 
#' 1. Build the contract objects and print the instance panel at the top of this
#'    chapter. Confirm `gd_ref` was computed at the `n_sel` you will actually use.
#' 2. Compute $\alpha_{\text{trunc}}$ from truncation. If it is below your intended
#'    $\alpha_{\max}$, stop: the constraint is inactive and truncation is the
#'    answer.
#' 3. Run `sel_truncation_cap()`. It costs nothing and needs no matrix. If it
#'    meets the budget at an acceptable index, stop.
#' 4. Sweep `sel_greedy()` over an $\omega$ grid that begins well below the
#'    crossover measured from your own data (here the index starts rising about
#'    `r fmt(1 / window_ends["fine_60", "first_rise_x_crossover"], 0)` times below it) and
#'    ends above the point where the plan becomes truncation, not a grid of round
#'    numbers, and with as many values as the cost allows: at the 1% budget of this
#'    chapter's dataset the best feasible index rose from
#'    `r fmt(dg1["60", "index"], 3)` at 60 values to `r fmt(dg1["5000", "index"], 3)` at
#'    5,000 (@sec-combinatorial-grid). Read the frontier; where along it to set the
#'    budget is the programme's decision (@sec-ocs locates no sharp knee on its
#'    dataset). An $N_{e,\text{par}}$ floor is a filter on the plans of this sweep
#'    (`ne_parents()`), not a reason to leave it.
#' 5. Only if a specific budget has to be hit that the densest sweep you can afford
#'    steps over, run an optimiser parameterised by the budget, and compare its plan
#'    with that sweep and not with one of tens of values: at the 1% budget of this
#'    chapter's dataset `sel_de()` at `r ev(ev_front)` to
#'    `r ev(de_cfg$evaluations[3])` evaluations did not pass the 5,000-value sweep
#'    (@tbl-combinatorial-grid-2, @tbl-combinatorial-grid-5). Try the local search of
#'    @sec-localsearch before the DE, which `search_benchmark.csv` has above `sel_de()`
#'    at both benchmark scales (3 seeds). If you run `sel_de()`, warm-start it with the
#'    best feasible greedy plan among the seeds, so that it cannot return less than the
#'    sweep (the improvement was measured at `r ev(de_cfg$evaluations[1])` evaluations
#'    only).
#' 6. Whatever returned the plan, validate it on the second lens and on allelic
#'    richness before it leaves the analysis (@sec-case-study).
#' 
#' The summary, within what was measured here, which is one simulated dataset at the
#' book scale. At `r ev(ev_front)` evaluations, the only evaluation budget at which five
#' diversity budgets were run, a 60-value greedy sweep reaches a higher index than
#' `sel_de()` at each of them; at the 1% diversity budget alone that holds also at
#' `r ev(de_cfg$evaluations[1])` evaluations. At the 1% diversity budget, the only
#' one run at larger evaluation budgets, the DE's mean index is above the best feasible
#' plan of that 60-value sweep at `r ev(de_cfg$evaluations[2])` evaluations and at the
#' printed default of `r ev(de_cfg$evaluations[3])` (@tbl-combinatorial-budget and @tbl-combinatorial-budget-position; seeds 1
#' to 10, and `r fresh_sum[["above"]]` of 30 fresh seeds at
#' `r ev(de_cfg$evaluations[2])`), at a wall-clock cost that rises with the budget. That
#' reversal does not survive a denser comparator: a sweep of 500 values, which took `r fmt(dg_secs[["500"]], 2)` s against
#' `r fmt(t_de_min, 2)` s for the shortest DE run, is within
#' `r format(abs(de_vs[["minus 500-value"]][3]), scientific = FALSE, digits = 2)` of the DE's mean at the printed default, and a
#' sweep of 5,000 values is above the DE's mean at every budget run
#' (@sec-combinatorial-grid), so the comparison with a 60-value sweep says little about
#' greedy and the DE's one measured offer, the diversity budget as an argument, is not
#' shown here to buy index. Seeded with the best greedy plan the DE improved on that
#' plan at `r ev(de_cfg$evaluations[1])` evaluations (@tbl-combinatorial-warm); a seeded DE cannot
#' return less than its best seed. The worth of the warm start at the larger budgets, the
#' five-budget comparison above `r ev(ev_front)` evaluations and any comparison of
#' local search with a dense sweep were not measured here, and nothing here is
#' measured at another scale. For the capped case at the benchmark production scale
#' something simpler is as good on index, the DE rows there being, at the book scale,
#' their starting plans; the cost table of @sec-choosing-cost is the reason to check
#' which row you are in before writing any optimisation code. An $N_{e,\text{par}}$
#' floor did not rule the cheap routes out in the measurement of this chapter (a filter
#' on a capped sweep met it under a cap of `r cap_d`, @tbl-combinatorial-floor; whether a floor
#' binds depends on the cap: a floor of 30 binds with no cap and under a cap of `r cap_5`,
#' where it leaves `r ft(cap5_chr, 30, "plans meeting budget and floor")` of
#' `r ft(cap5_chr, 0, "plans meeting budget and floor")` plans), and the one route with a floor
#' argument returned a plan below a floor that binds in one instance
#' (@sec-defast-restrictions).
