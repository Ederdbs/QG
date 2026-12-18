#' # Simulating lines, pools and crosses {#sec-simulating-crosses}
#' 
# 03-simulating-crosses -- standalone script of the chapter 03-simulating-crosses.qmd
# Book: https://ederdbs.github.io/QG/03-simulating-crosses.html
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
# Exact identities are asserted to a relative deviation of 1e-12. For the
# element-wise ones that exceeds the worst-case summation bound n * eps (at most
# 2m = 4000 terms: 8.9e-13). sum(G) adds 625^2 terms: its worst case, 8.7e-11,
# is above 1e-12, and there the tolerance rests on the sqrt(n) * eps = 1.4e-13
# scale of rounding errors that do not share one sign, which is not a bound.
# rel_dev = max |x - y| / max(1, max |y|); the achieved value is printed in the text.
tol_exact <- 1e-12
rel_dev <- function(x, y) max(abs(x - y)) / max(1, max(abs(y)))
# a deviation for inline prose: exactly 0 is said, not printed as 0.0e+00
dev_txt <- function(x) if (x == 0) "exactly 0" else fmt_sci(x)
# fixed-digit inline number with a true minus sign (U+2212; `$-$` before a digit
# does not close in Pandoc, which then prints the dollars)
num <- function(x, d = 4) sub("-", "\u2212", sprintf("%.*f", d, x), fixed = TRUE)
# production scale of R/00_data.R (documented there, not an object of the package)
n_prod <- 71

#' 
#' The Foundations part defined the quantities the book manages -- coancestry
#' (@sec-coancestry) and its partition over two pools (@sec-subdivided) -- the
#' response they are traded against (@sec-response), and heterosis under dominance
#' (@sec-heterosis). @sec-response drew its data from `simulate_pools()` and
#' @sec-heterosis from `simulate_lines()` and `simulate_data()`, both without
#' deriving them. This chapter builds the generator step by step, with
#' `simulate_lines()` and `simulate_data()`; @sec-sim-lines states what
#' `simulate_pools()` shares with them.
#' 
#' The package handles a selection run in two stages of data flow. Stage 1 turns
#' the parent lines into the objects that describe the hybrids
#' (@tbl-stage1-contract). Stage 2, `stage2_select()`, takes those objects, selects
#' `n_sel` hybrids under each diversity-loss budget of a grid by differential
#' evolution and reports the metrics of each selection against random subsets of
#' the same size; internally it builds the evaluation context `ctx` from them with
#' `build_ctx_from_stage1()`. `stage2_select()` reads the objects, not their
#' origin. That is deliberate: it is the seam at which this route swaps a
#' simulation for real data, which enter through `stage1_build()` under the input
#' requirements of @sec-sim-contract.
#' 
#' This chapter builds those objects. It also builds, at the teaching scale, the
#' A x B candidate set of `simulate_data(book_cfg)`. Not every later chapter works
#' on it (@sec-stages, for example, draws its data with `simulate_pools()`, and
#' @sec-alphasimr replaces the generator). Where it is used, the choices made here
#' -- how divergent the pools are (@sec-sim-divergence), how the index is
#' constructed (@sec-sim-traits) -- determine what there is to work with.
#' 
#' ## What has to be produced
#' 
#' @tbl-stage1-contract lists the three objects, and the optional fourth.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-stage1-contract
#| tbl-cap: "The stage-1 contract: the objects stage 1 hands to stage 2, with their shape (N hybrids, m markers, L lines) and the computations that need them. Stage 2 runs without `fL`; it loses only the pool decomposition."
#| echo: false
knitr::kable(data.frame(
  Object = c("`X`", "`f`", "`hybrids`", "`fL`"),
  Shape = c("N x m", "N x N", "N x (3 + n_traits)", "L x L, optional"),
  Content = c("hybrid marker matrix, values in 0/0.5/1",
              "molecular coancestry of the hybrids",
              "hybrid id, the two parent lines, predicted traits",
              "coancestry between lines"),
  `Needed for` = c("every frequency-based metric",
                   "every coancestry-based metric",
                   "the index, and the line-usage vector",
                   "only the heterotic-group decomposition"),
  check.names = FALSE))

#' 
#' ## Simulating the lines {#sec-sim-lines}
#' 
#' Two heterotic pools are generated with a Balding-Nichols-type model. From
#' @balding1995 this chapter takes the name of the model and the idea of
#' summarising population differentiation in a single parameter, and attributes to
#' it no particular parameterisation (the full text was not read). The Beta form of
#' @eq-balding-nichols is published under the Balding-Nichols name, for example as
#' Eq. 7 of @obrien2016, where the parameter is the inbreeding coefficient of a
#' within-sample population of *Plasmodium falciparum*; that source supports the
#' form of the density. The reading of $F_{BN}$ as the divergence of a pool from an
#' ancestral frequency, the uniform draw of the ancestral frequencies and the use on
#' two heterotic pools are the specification of `simulate_lines()`. Ancestral allele frequencies $p^{*}_k$ are drawn uniform on
#' $[0.05, 0.95]$, then pool A's frequency at marker $k$ is drawn as
#' 
#' $$p_{Ak} \sim \text{Beta}\left(p^{*}_k \frac{1 - F_{BN}}{F_{BN}},\quad
#'                                 (1 - p^{*}_k) \frac{1 - F_{BN}}{F_{BN}}\right),$$ {#eq-balding-nichols}
#' 
#' and independently for pool B ($p_{Bk}$), where $k = 1, \dots, m$ indexes
#' markers, $p^{*}_k \in [0.05, 0.95]$ is the ancestral frequency of the reference
#' allele (the allele the genotype codes count), $p_{Ak}, p_{Bk}$ are
#' the pool frequencies of that allele (in $(0, 1)$ with probability one under
#' @eq-balding-nichols, and in $[0, 1]$ as computed: `rbeta()` works in floating
#' point and returns exactly 1 for some draws at the largest $F_{BN}$ of the grid
#' of @sec-sim-divergence, as asserted there),
#' and $F_{BN} \in (0, 1)$ is the parameter `fst` of the configuration
#' (@sec-notation).
#' 
#' The Beta of @eq-balding-nichols has mean $p^{*}_k$ and variance
#' $F_{BN}\, p^{*}_k (1 - p^{*}_k)$ (from $\mathrm{Var} = ab/[(a+b)^2(a+b+1)]$
#' for the shape parameters $a$ and $b$ of a Beta, here with
#' $a + b = (1 - F_{BN})/F_{BN}$): $F_{BN}$ is the divergence of *each* pool from
#' the ancestral frequency, measured as that variance in units of
#' $p^{*}_k(1 - p^{*}_k)$, not a divergence between the two pools. The ancestral
#' frequency $p^{*}_k$ belongs to the draw: it is a parameter of the simulation
#' and is never observed in the data. It is neither a pool frequency
#' $p_{Ak}$, $p_{Bk}$ nor the frozen base `ctx$p0` of the candidate set, which is
#' a sample quantity of the hybrids (defined at the end of @sec-ctx-built). Between the pools,
#' $\mathrm{Var}(p_{Ak} - p_{Bk}) = 2 F_{BN}\, p^{*}_k (1 - p^{*}_k)$, and the
#' $F_{ST}$ statistic of @eq-f-stats computed on two pools of unbounded size
#' estimates approximately $F_{BN}/(2 - F_{BN})$ (@sec-notation): at the book's
#' $F_{BN}$ = `r book_cfg$fst` that is `r num(book_cfg$fst / (2 - book_cfg$fst), 3)`,
#' not `r book_cfg$fst`. That is a value for pools of unbounded size; computed on
#' the sampled lines of this chapter the statistic is larger (@tbl-divergence-grid,
#' @sec-sim-divergence).
#' 
#' Genotypes are then drawn as $2 \times \text{Bernoulli}(p)$: a line carries 0 or
#' 2 copies of the reference allele at each marker, so every
#' line is fully homozygous, as an inbred line should be. @tbl-line-genotypes checks
#' the result.
#' 
## -----------------------------------------------------------------------------
cat(deparse(simulate_lines), sep = "\n")

#' 
## -----------------------------------------------------------------------------
#| label: tbl-line-genotypes
#| tbl-cap: "Line genotype matrix `L` at the teaching scale: its size (lines by markers) and the number of elements equal to 0 and to 2 among its first 5 lines and 200 markers. No element of the whole matrix takes another value (asserted in the chunk)."
L <- simulate_lines(book_cfg)
stopifnot(all(L %in% c(0, 2)))
# same lines and X as simulate_pools() called with book_cfg's values. The values
# of @sec-response's chunk coincide with these (that chunk asserts its fst and
# seed equal book_cfg's)
sim_02b <- simulate_pools(n_A = book_cfg$n_pool_A, n_B = book_cfg$n_pool_B,
                          m = book_cfg$m, fst = book_cfg$fst, seed = book_cfg$seed)
stopifnot(identical(2 * sim_02b[["GL"]], L),
          identical(sim_02b[["X"]], simulate_data(book_cfg)[["X"]]))
blk <- L[1:5, 1:200]
data.frame(
  quantity = c("lines (rows of L)", "markers (columns of L)",
               "elements equal to 0, first 5 lines x 200 markers",
               "elements equal to 2, first 5 lines x 200 markers"),
  value = c(nrow(L), ncol(L), sum(blk == 0), sum(blk == 2)))

#' 
#' Only 0 and 2 appear: no residual heterozygotes. With real data those must be
#' imputed or dropped before this point, because the hybrid-genotype identity in
#' @sec-coancestry assumes homozygous parents.
#' 
#' `simulate_pools()`, which drew the data of @sec-response, uses the same
#' Balding-Nichols form for the pool frequencies, homozygous lines and the A x B
#' factorial, but a different trait: `n_qtl` loci with independent effects plus
#' noise, where the traits of @sec-sim-traits have correlated effects at every
#' marker and no noise. Called with `book_cfg`'s values (`r book_cfg$n_pool_A` +
#' `r book_cfg$n_pool_B` lines, $m$ = `r book_cfg$m`, `fst` = `r book_cfg$fst`,
#' seed `r book_cfg$seed`), which are the arguments of the call in @sec-response
#' (its chunk asserts that its `fst` and seed equal `book_cfg`'s), it returns the
#' same lines and the same hybrid marker matrix `X` as this chapter (asserted in
#' the chunk of @tbl-line-genotypes). The identity is claimed at these arguments
#' only. `simulate_pools()` clamps its pool frequencies to
#' $[10^{-6}, 1 - 10^{-6}]$ and `simulate_lines()` does not, so the pool
#' frequencies of the two functions agree to within $10^{-6}$ and not exactly; and
#' the two consume R's random stream in the same order up to the lines only if no
#' Beta draw of `simulate_lines()` is exactly 0 or 1, because `rbinom()` takes no
#' uniform draw at a probability of exactly 0 or 1 and does take one at the clamped
#' value. Such draws become more frequent as $F_{BN}$ grows and the Beta shape
#' parameters fall.
#' 
#' ### What the generator assumes {#sec-sim-assumptions}
#' 
#' The data of this chapter are generated under the assumptions listed here, and the
#' numbers it reports (the grid, the replicates, the expectations derived for the
#' divergence knob) are conditional on them. The exact algebraic identities it
#' checks do not need them all: the per-hybrid heterozygous fraction equals
#' $1 - f^L_{ab}$ ($f^L_{ab}$ the coancestry between the parent lines $a$ and $b$)
#' for any inbred parents, the identity of $f$ with
#' `tcrossprod(cbind(X, 1 - X)) / m` holds for any marker matrix coded 0, 0.5, 1,
#' and the elements of VanRaden's $\mathbf G$ sum to zero for any panel centred on
#' its own sample frequencies.
#' Independence across loci enters the dispersion of the replicates, not the
#' expectations, which are sums over loci.
#' 
#' In the labels A1--A8 (listed in @sec-hybrid-programme; @sec-backcross maps all
#' eight for its own operation) the generator meets A1, A2, A5, A7 and A8, and the
#' frozen base of A6 is the `p0` it stores once in `ctx`; A3 and A4 do not arise,
#' because one generation of lines is drawn once, with no recycling and no cycles.
#' 
#' - *Biallelic, unlinked markers; pools drawn apart by a neutral model.* Both pool
#'   frequency vectors are drawn from one ancestral vector by @eq-balding-nichols,
#'   which represents drift alone (no selection, mutation or migration after the
#'   split), and the loci are independent of one another: $p^{*}_k$, $p_{Ak}$,
#'   $p_{Bk}$ and every genotype are drawn independently across $k$. That
#'   neutrality is a property of the draw, not of the role of the markers later: the
#'   traits of @sec-sim-traits give every marker an effect, so wherever the index is
#'   selected on, the markers the metrics read are themselves under selection (A5,
#'   @sec-hybrid-programme and @sec-genomic-era). There is no genetic map and no
#'   recombination, and within a pool the draw creates no linkage disequilibrium
#'   beyond that of sampling a finite number of lines. The merged set of the lines
#'   of both pools is structured: there, loci are associated through the frequency
#'   differences between the pools, an association this chapter does not measure.
#'   @sec-sizing (one cross, filial generations F1 to F4) and @sec-backcross (one
#'   conversion) are where
#'   a map and recombination first appear, in the simulators of the package;
#'   @sec-alphasimr relaxes this too, adding outbred founders, directional dominance
#'   and several generations of selection.
#' - *Unrelated lines, inbred by fiat.* Given $p_{Ak}$, the lines of pool A are
#'   independent draws of $2 \times \text{Bernoulli}(p_{Ak})$ at each locus, and
#'   likewise for pool B: there is no pedigree and no shared descent among lines of
#'   a pool beyond what the pool frequency carries. Each line is drawn directly
#'   at fixation (0 or 2 at every marker); the generator does not model the
#'   doubled-haploid or selfing path that produces inbred lines in a programme
#'   (@sec-hp-cycle); @sec-sizing models the selfing path, F1 to F4, for one cross.
#' - *Equal pool sizes and the complete A x B factorial.* $n_A = n_B$ (numbers of
#'   lines of pool A and of pool B) in the
#'   configuration, and every A x B combination is formed once, with equal weight
#'   (@sec-sim-hybrids). This is an assumption, not a property of hybrid programmes:
#'   the identities of the grid of @tbl-divergence-grid that tie the heterozygous fraction to
#'   $GD_T + GD_{BS}$, the total plus the between-pool gene diversity of
#'   @sec-subdivided, need it. @sec-mating and @sec-joint choose which crosses
#'   are made instead.
#' - *Additive traits, effects at every marker, known without error*
#'   (@sec-sim-traits): no dominance and no prediction error. Dominance enters in
#'   @sec-heterosis and @sec-alphasimr, and prediction
#'   error in @sec-genomic-prediction.
#' 
#' ### The divergence knob {#sec-sim-divergence}
#' 
#' `fst` sets how much of the pools' diversity sits *between* them rather than
#' within. What the divergence buys is less obvious than it looks:
#' @fig-divergence-het plots the
#' heterozygous fraction of the F1 (the observed heterozygosity $H_o$ of
#' @sec-hp-popgen, here over the hybrids of the complete factorial) over a grid of
#' $F_{BN}$,
#' @tbl-divergence-grid gives the coancestries and diversity components behind it,
#' and @tbl-divergence-trade the changes between the two ends of the grid. The
#' grid uses the teaching configuration (`r book_cfg$n_pool_A` + `r book_cfg$n_pool_B`
#' lines, $m$ = `r book_cfg$m`) with `fst` replaced by the grid value, so its row at
#' $F_{BN}$ = `r book_cfg$fst` is the F1 of the lines `L` of @sec-sim-lines and the heterozygous
#' fraction of @tbl-diagonal of @sec-coancestry (asserted against `L` in the chunk).
#' 
## -----------------------------------------------------------------------------
#| include: false
fst_grid <- c(0.02, 0.05, 0.10, 0.15, 0.25, 0.40)
cfg_txt <- sprintf("%d + %d lines, %d markers", book_cfg$n_pool_A,
                   book_cfg$n_pool_B, book_cfg$m)

#' 
## -----------------------------------------------------------------------------
#| label: divergence-trade-replicates
# the two trade ratios and the heterozygous fraction over replicate grids at the
# two ends; simulate_lines() seeds from cfg$seed, so seed s is explicit
gd_ends <- function(fst, seed) {
  cfg <- modifyList(book_cfg, list(fst = fst, seed = seed))
  fL  <- molecular_coancestry(simulate_lines(cfg) / 2)
  A <- seq_len(cfg$n_pool_A); B <- cfg$n_pool_A + seq_len(cfg$n_pool_B)
  f_til <- mean(c(fL[A, A], fL[B, B])); f_bar <- mean(fL)
  c(GD_WS = 1 - f_til, GD_BS = f_til - f_bar, GD_T = 1 - f_bar,
    het = 1 - mean(fL[A, B]))
}
n_rep <- 200
rep_lo <- vapply(seq_len(n_rep), function(s) gd_ends(min(fst_grid), s), numeric(4))
rep_hi <- vapply(seq_len(n_rep), function(s) gd_ends(max(fst_grid), s), numeric(4))
rep_x  <- rep_hi - rep_lo                        # change, largest minus smallest
rep_ratio <- rbind(-rep_x["GD_BS", ] / rep_x["GD_T", ],
                   -rep_x["GD_WS", ] / rep_x["GD_BS", ])
rep_het_diff <- rep_x["het", ]                   # paired by seed

#' 
## -----------------------------------------------------------------------------
#| label: divergence-conditional
# p*_k of @eq-balding-nichols is a parameter of the draw that simulate_lines()
# does not return: redraw it from the same stream and assert that continuing
# the stream reproduces the lines L, so the redraw cannot drift from the function
bn <- function(p, fst) rbeta(length(p), p * (1 - fst) / fst, (1 - p) * (1 - fst) / fst)
draw <- function(n, p) matrix(2 * rbinom(n * length(p), 1, rep(p, each = n)), nrow = n)
lines_given <- function(p_star, fst) {
  pA <- bn(p_star, fst)
  pB <- bn(p_star, fst)
  rbind(draw(book_cfg$n_pool_A, pA), draw(book_cfg$n_pool_B, pB))
}
set.seed(book_cfg$seed)
p_star <- runif(book_cfg$m, 0.05, 0.95)
stopifnot(identical(lines_given(p_star, book_cfg$fst), L))
het_cond <- mean(2 * p_star * (1 - p_star))
# at the largest F_BN of the grid some Beta draws of pool A (same stream as the
# grid point) are returned as exactly 1 in floating point
set.seed(book_cfg$seed)
p_anc <- runif(book_cfg$m, 0.05, 0.95)
stopifnot(any(bn(p_anc, max(fst_grid)) == 1))
# heterozygous fraction over redraws of pools and lines with p* held fixed;
# seeds disjoint from book_cfg$seed and from those of the replicates above
n_cond <- 200
het_given <- function(fst, seed) {
  set.seed(seed)
  fL <- molecular_coancestry(lines_given(p_star, fst) / 2)
  A <- seq_len(book_cfg$n_pool_A); B <- book_cfg$n_pool_A + seq_len(book_cfg$n_pool_B)
  1 - mean(fL[A, B])
}
cond <- vapply(c(lo = min(fst_grid), hi = max(fst_grid)), function(fst)
  vapply(book_cfg$seed + n_rep + seq_len(n_cond), het_given, numeric(1), fst = fst),
  numeric(n_cond))
m_cond  <- colMeans(cond)
sd_cond <- apply(cond, 2, sd)
# E[het | p*] = het_cond exactly (pA, pB independent with mean p*); tolerance
# 4 Monte Carlo standard errors
stopifnot(abs(m_cond - het_cond) < 4 * sd_cond / sqrt(n_cond))

#' 
## -----------------------------------------------------------------------------
#| include: false
div <- vapply(fst_grid, function(fst) {
  cfg <- modifyList(book_cfg, list(fst = fst))
  Lx  <- simulate_lines(cfg)
  fL  <- molecular_coancestry(Lx / 2)
  A   <- seq_len(cfg$n_pool_A); B <- cfg$n_pool_A + seq_len(cfg$n_pool_B)
  f_til <- mean(c(fL[A, A], fL[B, B]))   # group coancestry, self included
  f_bar <- mean(fL)
  # a hybrid A x B is heterozygous wherever its parents differ
  c(between_pool_f = mean(fL[A, B]),
    within_pool_f  = f_til,
    het_fraction   = 1 - mean(fL[A, B]),
    GD_WS = 1 - f_til, GD_BS = f_til - f_bar, GD_T = 1 - f_bar)
}, numeric(6))

het_exp <- 2 * (0.5 - (0.9^2 / 12 + 0.25))   # 2 E[p(1-p)], p ~ U(0.05, 0.95)
cap_het <- sprintf("Heterozygous fraction of the A x B F1 (fraction of markers at which the two inbred parent lines differ, averaged over every A x B hybrid) against the Balding-Nichols parameter. Filled circles joined by a line: one simulated pair of pools per grid point (teaching scale: %s; seed %d, so the same ancestral frequency vector $p^{*}$ at every point). Dotted line: expectation conditional on that vector, the mean over markers of $2p^{*}_k(1 - p^{*}_k)$; it is the reference of the circles. Open squares with bars: mean and s.d. over %d replicate pairs of pools (seeds 1 to %d), each with its own ancestral vector, at the two ends of the grid only; the bars therefore include the redraw of that vector. Dashed line: expectation over the ancestral draw, $2E[p^{*}(1 - p^{*})]$ for $p^{*}$ uniform on [0.05, 0.95]; it is the reference of the squares. Neither expectation depends on the parameter. The vertical axis is zoomed to the range of the draws, not 0 to 1.", cfg_txt, book_cfg$seed, n_rep, n_rep)
alt_het <- sprintf("Line plot of the heterozygous fraction of the F1, on a vertical axis zoomed to the range of the draws, against the Balding-Nichols parameter from %.2f to %.2f. The six single-draw points, which share one ancestral frequency vector, span %.4f and all lie above a dotted horizontal line at the expectation conditional on that vector, %.4f; a dashed horizontal line at %.4f marks the expectation over the ancestral draw. At the two ends of the grid an open square with a bar marks the mean and standard deviation over %d replicate draws with their own ancestral vectors: %.4f and %.4f at %.2f, %.4f and %.4f at %.2f.", min(fst_grid), max(fst_grid), diff(range(div["het_fraction", ])), het_cond, het_exp, n_rep, mean(rep_lo["het", ]), sd(rep_lo["het", ]), min(fst_grid), mean(rep_hi["het", ]), sd(rep_hi["het", ]), max(fst_grid))
cap_grid <- sprintf("Divergence grid behind @fig-divergence-het, one simulated pair of pools per row (teaching scale: %s). $F_{BN}$: the Balding-Nichols parameter; $\\bar f^{L}_{AB}$: mean line coancestry between a pool-A and a pool-B line; $\\tilde f$: group coancestry within a pool, self-coancestry included; heterozygous fraction: of the A x B F1; $GD_{WS}$, $GD_{BS}$, $GD_T$: the gene-diversity components of @sec-subdivided.", cfg_txt)

#' 
## -----------------------------------------------------------------------------
#| label: fig-divergence-het
#| fig-cap: !expr cap_het
#| fig-alt: !expr alt_het

d <- data.frame(fst = fst_grid, t(div))
# equal pool sizes: 1 - mean f^L_AB = GD_T + GD_BS exactly
dev_grid <- rel_dev(d$het_fraction, d$GD_T + d$GD_BS)
# the row at book_cfg$fst is the F1 of the lines L of this chapter
i_cfg <- which(d$fst == book_cfg$fst)
a_L <- seq_len(book_cfg$n_pool_A); b_L <- book_cfg$n_pool_A + seq_len(book_cfg$n_pool_B)
dev_row <- abs(d$het_fraction[i_cfg] -
               (1 - mean(molecular_coancestry(L / 2)[a_L, b_L])))
stopifnot(dev_grid < tol_exact, length(i_cfg) == 1, dev_row < tol_exact,
          all(d$het_fraction > het_cond))   # every point above E[het | p*]
# replicate mean +/- s.d. at the two ends (rep_lo, rep_hi of the chunk above)
rep_end <- cbind(lo = rep_lo["het", ], hi = rep_hi["het", ])
m_end <- colMeans(rep_end); s_end <- apply(rep_end, 2, sd)
x_end <- range(fst_grid)
# axis zoomed to the draws (a 0-1 axis hides a bar of s.d. 0.003)
y_rng <- range(d$het_fraction, het_exp, het_cond, m_end - s_end, m_end + s_end)
plot(d$fst, d$het_fraction, type = "b", pch = 19,
     ylim = y_rng + c(-1, 1) * 0.25 * diff(y_rng),
     xlab = expression(F[BN]),
     ylab = "heterozygous fraction of the F1")
abline(h = het_exp, lty = 2)
abline(h = het_cond, lty = 3, lwd = 2)
arrows(x_end, m_end - s_end, x_end, m_end + s_end, angle = 90, code = 3,
       length = 0.05, col = "grey35")
points(x_end, m_end, pch = 22, bg = "white", col = "grey35")
# inset: keeps the legend clear of the error bar at the left end
legend("topleft", inset = c(0.06, 0), bty = "n", lty = c(1, 3, NA, 2), lwd = c(1, 2, 1, 1),
       pch = c(19, NA, 22, NA), pt.bg = "white",
       col = c("black", "black", "grey35", "black"),
       legend = c("one draw per point", "expectation given p* (circles)",
                  sprintf("mean +/- s.d., %d draws (squares)", n_rep),
                  "expectation over p* (squares)"))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-divergence-grid
#| tbl-cap: !expr cap_grid
knitr::kable(fmt(d), col.names = c("$F_{BN}$", "$\\bar f^{L}_{AB}$", "$\\tilde f$",
                                   "het. fraction", "$GD_{WS}$", "$GD_{BS}$", "$GD_T$"))

#' 
## -----------------------------------------------------------------------------
#| label: divergence-trade
n_g <- nrow(d)
dWS <- d$GD_WS[n_g] - d$GD_WS[1]
dBS <- d$GD_BS[n_g] - d$GD_BS[1]
dT  <- d$GD_T[n_g]  - d$GD_T[1]
# GD_T = GD_WS + GD_BS on the grid, hence the two trade ratios are one number
stopifnot(rel_dev(d$GD_T, d$GD_WS + d$GD_BS) < tol_exact,
          rel_dev(-dWS / dBS, 1 + 1 / (dBS / -dT)) < tol_exact)
# excess of between-pool over within-pool crosses (pairs of lines drawn with
# replacement), counted marker by marker on the lines L: it is the squared
# difference of the pools' sampled line frequencies (L is coded 0/2)
het_x <- function(i, j)
  colMeans(L[rep(i, length(j)), ] != L[rep(j, each = length(i)), ])
excess <- het_x(a_L, b_L) - (het_x(a_L, a_L) + het_x(b_L, b_L)) / 2
y_line <- (colMeans(L[a_L, ]) - colMeans(L[b_L, ])) / 2
stopifnot(rel_dev(excess, y_line^2) < tol_exact,
          rel_dev(mean(excess), 2 * d$GD_BS[i_cfg]) < tol_exact)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-divergence-trade
#| tbl-cap: "Change in each gene-diversity component of @tbl-divergence-grid from the smallest to the largest $F_{BN}$ of the grid (largest minus smallest), and two ratios between those changes, of which the second equals 1 plus the reciprocal of the first because $GD_T = GD_{WS} + GD_{BS}$. Same single draw per grid point as @tbl-divergence-grid."
fmt(data.frame(
  quantity = c("change in $GD_{WS}$", "change in $GD_{BS}$", "change in $GD_T$",
               "$GD_{BS}$ gain / $GD_T$ loss", "$GD_{WS}$ loss / $GD_{BS}$ gain"),
  value = c(dWS, dBS, dT, -dBS / dT, -dWS / dBS)))

#' 
#' Across a `r num(max(fst_grid) / min(fst_grid), 0)`-fold range of $F_{BN}$ the
#' heterozygous fraction stays between `r num(min(d$het_fraction))` and
#' `r num(max(d$het_fraction))`. Each point is one draw of a finite pair of pools,
#' and all `r length(fst_grid)` share the ancestral vector $p^{*}$ of seed
#' `r book_cfg$seed`. Their expectation is therefore the one conditional on that
#' vector, the mean over markers of $2p^{*}_k(1 - p^{*}_k)$,
#' `r num(het_cond)`, which contains no $F_{BN}$; all the points lie above it, by
#' `r num(min(d$het_fraction) - het_cond)` to
#' `r num(max(d$het_fraction) - het_cond)`. Over `r n_cond` redraws of pools and
#' lines with $p^{*}$ held at that vector, at the two ends of the grid, the
#' heterozygous fraction has mean `r num(m_cond[["lo"]])` (s.d.
#' `r num(sd_cond[["lo"]])`) at $F_{BN}$ = `r num(min(fst_grid), 2)` and
#' `r num(m_cond[["hi"]])` (s.d. `r num(sd_cond[["hi"]])`) at $F_{BN}$ =
#' `r num(max(fst_grid), 2)`. That is the scatter of a plotted point about its own
#' expectation, and one point per value of $F_{BN}$ cannot separate a flat line
#' from a trend of that size.
#' 
#' The replicate draws behind the squares and bars of @fig-divergence-het answer a
#' different question, because each of them redraws $p^{*}$ as well (seeds 1 to
#' `r n_rep`, the two ends of the grid only); their expectation is
#' $E[2p^{*}(1 - p^{*})]$ = `r num(het_exp)`. Over them the heterozygous fraction
#' has mean `r num(mean(rep_lo["het", ]))` (s.d. `r num(sd(rep_lo["het", ]))`) at
#' $F_{BN}$ = `r num(min(fst_grid), 2)` and `r num(mean(rep_hi["het", ]))` (s.d.
#' `r num(sd(rep_hi["het", ]))`) at $F_{BN}$ = `r num(max(fst_grid), 2)`; the mean
#' change between the ends, paired by seed (the two members of a pair share
#' $p^{*}$), is `r fmt_sci(mean(rep_het_diff), 2)` with standard error
#' `r fmt_sci(sd(rep_het_diff) / sqrt(n_rep), 2)`, `r num(abs(mean(rep_het_diff)) / (sd(rep_het_diff) / sqrt(n_rep)), 2)`
#' standard errors from zero. The flatness rests on the two expectations, neither
#' of which contains $F_{BN}$ (the one over the ancestral draw is derived in
#' @sec-heterosis-flat), and on that paired change, not on the line through the
#' points.
#' 
#' Over the same range, in the terms of @sec-subdivided with $\tilde f$ the
#' group coancestry within a pool (self-coancestry included),
#' the within-subpopulation gene diversity $GD_{WS} = 1 - \tilde f = GD_{WI} + GD_{BI}$ of @eq-gd-partition changes by $`r sprintf("%.4f", dWS)`$, the between-pool component $GD_{BS}$ by
#' `r num(dBS)` and the total $GD_T$ by $`r sprintf("%.4f", dT)`$. These three changes satisfy
#' one linear relation, because $GD_T = GD_{WS} + GD_{BS}$ (@eq-gd-partition,
#' asserted on the grid in the code behind @tbl-divergence-trade). Writing
#' $\Delta$ for the value at the largest minus the value at the smallest $F_{BN}$,
#' $\Delta GD_{WS} = \Delta GD_T - \Delta GD_{BS}$, so that
#' 
#' $$\frac{-\Delta GD_{WS}}{\Delta GD_{BS}} =
#'   1 + \left(\frac{\Delta GD_{BS}}{-\Delta GD_T}\right)^{-1} .$$
#' 
#' The $GD_{BS}$ gain is `r num(-dBS / dT, 2)` times the $GD_T$ loss, against an
#' expectation under drift in two equal pools of 1 (@sec-subdivided); the
#' within-pool loss is `r num(-dWS / dBS, 2)` times the $GD_{BS}$ gain, against 2.
#' This is one comparison with the drift expectation written two ways, not two. It
#' is a single draw: over the `r n_rep` replicate grids the first ratio has mean
#' `r num(mean(rep_ratio[1, ]), 3)` and standard deviation
#' `r num(sd(rep_ratio[1, ]), 3)`, so the departure of this draw from 1 is within
#' ordinary sampling variation.
#' 
#' The `stopifnot()` in the code of @fig-divergence-het
#' asserts the identity that ties the trade to the flat line (deviation
#' `r dev_txt(dev_grid)`, tolerance `r fmt_sci(tol_exact, 1)`): with equal pool sizes the
#' heterozygous fraction is exactly $GD_T + GD_{BS}$, the identity
#' $H_o = GD_T + GD_{BS}$ on the complete factorial (@eq-het-wi-hyb), so a constant
#' heterozygous fraction means that what $GD_{BS}$ gains, $GD_T$ loses.
#' 
#' In expectation that is not an artefact of this grid, under the assumptions of
#' @sec-sim-assumptions. For
#' the F1 of inbred parents $a$ and $b$ the heterozygous fraction is exactly
#' $1 - f^{L}_{ab}$, hybrid by hybrid (asserted in the chunk of
#' @tbl-ctx-check); its mean over the complete A x B factorial is
#' $1 - \bar f^{L}_{AB}$, with $\bar f^{L}_{AB}$ the mean
#' coancestry between a pool-A and a pool-B line. It is the between-pool coancestry
#' that @sec-subdivided and @sec-notation write $\theta_{AB}$, there weighted by
#' line usage; on the complete factorial the weights are uniform and the two
#' coincide (@sec-heterosis). @sec-heterosis-flat derives the neutral expectation
#' per marker: for pools of unbounded size (@eq-het-bn-halves) the shared term
#' $2\bar p(1 - \bar p)$ (here $GD_T$) loses and the divergence term (here
#' $GD_{BS}$) gains $F_{BN}\,p^{*}q^{*}$, with $q^{*} = 1 - p^{*}$ and
#' $\bar p = (p_{Ak} + p_{Bk})/2$ the mean of the two pool frequencies at marker
#' $k$; with the sample frequencies of $n_A$ and $n_B$ lines, from which $\bar p$
#' is then formed in the same way, an offset
#' $E[2p^{*}q^{*}](1 - F_{BN})(1/n_A + 1/n_B)/4$ is added to the divergence term and
#' subtracted from the shared term. Here $n_A = n_B$, and the change of that offset
#' along the grid multiplies both expected changes by $(1 - 1/n_A)$, so the ratio of
#' the expected changes remains 1 (and that of the within-pool loss to the
#' $GD_{BS}$ gain remains 2). With $n_A$ = `r book_cfg$n_pool_A` and the
#' $F_{BN}$ range of the grid, the expected change, over the draw of $p^{*}$, is
#' `r num(diff(range(fst_grid)) * het_exp / 2 * (1 - 1 / book_cfg$n_pool_A))`,
#' against `r num(diff(range(fst_grid)) * het_exp / 2)` for unbounded pools.
#' 
#' The same offset separates @tbl-divergence-grid from the unbounded-pool value of
#' $F_{BN}/(2 - F_{BN})$ (@sec-sim-lines). The ratio $GD_{BS}/GD_T$ (the $F_{ST}$
#' of @eq-f-stats) of the grid is `r num(d$GD_BS[i_cfg] / d$GD_T[i_cfg], 3)` at
#' $F_{BN}$ = `r num(d$fst[i_cfg], 2)` and `r num(d$GD_BS[1] / d$GD_T[1], 3)` at
#' `r num(d$fst[1], 2)`, one draw each, against
#' `r num(d$fst[i_cfg] / (2 - d$fst[i_cfg]), 3)` and
#' `r num(d$fst[1] / (2 - d$fst[1]), 3)` for unbounded pools. With $n_A = n_B$ the
#' ratio of the two expectations is
#' $[F_{BN} + (1 - F_{BN})/n_A] / [2 - F_{BN} - (1 - F_{BN})/n_A]$, that is
#' `r num((d$fst[i_cfg] + (1 - d$fst[i_cfg]) / book_cfg$n_pool_A) / (2 - d$fst[i_cfg] - (1 - d$fst[i_cfg]) / book_cfg$n_pool_A), 3)`
#' and
#' `r num((d$fst[1] + (1 - d$fst[1]) / book_cfg$n_pool_A) / (2 - d$fst[1] - (1 - d$fst[1]) / book_cfg$n_pool_A), 3)`
#' at those two values. Of the expected $GD_{BS}$, line sampling contributes the
#' fraction $[(1 - F_{BN})/n_A] / [F_{BN} + (1 - F_{BN})/n_A]$:
#' `r num((1 - d$fst[1]) / book_cfg$n_pool_A / (d$fst[1] + (1 - d$fst[1]) / book_cfg$n_pool_A), 3)`
#' at $F_{BN}$ = `r num(d$fst[1], 2)` and
#' `r num((1 - d$fst[i_cfg]) / book_cfg$n_pool_A / (d$fst[i_cfg] + (1 - d$fst[i_cfg]) / book_cfg$n_pool_A), 3)`
#' at `r num(d$fst[i_cfg], 2)`.
#' 
#' What this chapter measures is the heterozygous fraction and its split into
#' $GD_T$ and $GD_{BS}$. Its data carry no dominance (the traits of @sec-sim-traits are
#' additive), so the heterozygous fraction is not heterosis here. It is the F1
#' heterosis over the inbred mid-parent, per locus, only for flat dominance,
#' $d_k = 1$ at every locus (@eq-het-value), and its identification with
#' $GD_T + GD_{BS}$ needs in addition inbred parents, the complete A x B factorial
#' and equal pool weights, the conditions of the $GD_{BS}$ row of @tbl-keystone.
#' Under those conditions, and for pools drawn from one ancestral vector by
#' @eq-balding-nichols, the expected heterosis of an A x B cross over its inbred
#' mid-parent does not change with $F_{BN}$: in expectation over the draw of the
#' pools, $GD_{BS}$ gains what $GD_T$ loses. The statement holds for that
#' comparator only.
#' 
#' Take instead within-pool crosses (pairs of lines of one pool
#' drawn with replacement, averaged over the two pools), whose mean heterozygous
#' fraction is $1 - \tilde f = GD_{WS}$. The excess of the between-pool crosses over
#' them is then $(GD_T + GD_{BS}) - GD_{WS} = 2\,GD_{BS}$ per locus at $d_k = 1$,
#' and it rises in expectation with $F_{BN}$: on this grid, one draw per point, from
#' `r num(2 * d$GD_BS[1])` to `r num(2 * d$GD_BS[n_g])`. For any dominance effects
#' $d_k \in \mathbb{R}$ the excess in mean dominance value, summed over markers, is
#' $\sum_k d_k (\tilde p_{Ak} - \tilde p_{Bk})^2$, where
#' $\tilde p_{Ak}, \tilde p_{Bk} \in [0, 1]$ are the frequencies of the reference
#' allele at marker $k$ among the $n_A$ sampled lines of pool A and the $n_B$ of
#' pool B (the $\tilde p_A$, $\tilde p_B$ of @sec-notation with every line used
#' equally); the identity behind it, marker by marker, is asserted on the lines `L`
#' in the code behind @tbl-divergence-trade. These are not the $p_{Ak}$, $p_{Bk}$ of
#' @eq-balding-nichols, the Beta draws from which the lines are sampled;
#' in @eq-het-expected and @sec-heterosis-identity, $p_{Ak}$, $p_{Bk}$ are instead
#' the frequencies over a pool's lines, that is, $\tilde p_{Ak}$,
#' $\tilde p_{Bk}$, whereas @sec-heterosis-flat writes $p_A$, $p_B$ for the
#' Balding-Nichols draws and $\hat p_A$, $\hat p_B$ for the line frequencies.
#' 
#' Over the draw of pools and lines, with $n_A = n_B$,
#' $E[(\tilde p_{Ak} - \tilde p_{Bk})^2 \mid p^{*}_k] =
#' 2 p^{*}_k q^{*}_k [F_{BN} + (1 - F_{BN})/n_A]$, which rises with $F_{BN}$ for
#' $n_A > 1$ (it is the sum of the two pools' variances about $p^{*}_k$, each the
#' Beta variance of @sec-sim-lines plus the binomial sampling of $n_A$ lines). Hence for $d_k > 0$ fixed independently of the draw the expected
#' excess rises under neutral divergence, and no association between $d$ and the
#' divergence is needed for that (@sec-heterosis-alignment). Where $d$ sits relative
#' to the pool frequencies does change the heterosis of a between-pool cross over its inbred
#' mid-parent (@sec-heterosis-alignment); this chapter does not examine that.
#' 
#' Whether $GD_{BS}$ is to be preserved is not a consequence of the flat line:
#' @tbl-keystone in @sec-subdivided has it monitored, neither minimised as a symptom
#' of drift nor a target, because the F1 heterozygosity depends on $\theta_{AB}$
#' alone, which holding $GD_{BS}$ neither secures nor is needed for (end of
#' @sec-keystone).
#' 
#' ## From lines to hybrids {#sec-sim-hybrids}
#' 
#' Every A x B combination is formed. With `r book_cfg$n_pool_A` lines per pool
#' that is `r book_cfg$n_pool_A * book_cfg$n_pool_B` candidates; at the production
#' scale of `r n_prod` lines per pool it is `r n_prod^2`. @tbl-hybrid-dims gives the
#' size of the resulting dosage matrix `M` and @tbl-ped-head the first rows of the
#' pedigree `ped`.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-hybrid-dims
#| tbl-cap: "Dimensions of the hybrid dosage matrix `M` (values 0/1/2) at the teaching scale: one row per A x B combination, one column per marker."
cfg <- book_cfg
a_ids <- seq_len(cfg$n_pool_A)
b_ids <- cfg$n_pool_A + seq_len(cfg$n_pool_B)
ped <- expand.grid(a = a_ids, b = b_ids)
M   <- (L[ped$a, , drop = FALSE] + L[ped$b, , drop = FALSE]) / 2   # 0/1/2
data.frame(dimension = c("hybrids (rows of M)", "markers (columns of M)"),
           value = dim(M))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-ped-head
#| tbl-cap: "First three rows of the pedigree `ped` of the complete A x B factorial: `a` is the row of `L` of the pool-A parent and `b` that of the pool-B parent (pool-B lines are numbered after pool A)."
head(ped, 3)

#' 
#' The factorial structure matters more than it looks. Because every line appears
#' in many candidate hybrids, selecting hybrids is really selecting *line usage* --
#' and that observation, made precise in @sec-collapse, is what makes the whole
#' problem tractable at production scale.
#' 
#' ## Predicted traits {#sec-sim-traits}
#' 
#' Marker effects are drawn correlated across traits, through a Cholesky factor of
#' a fixed correlation matrix, and the predicted values are the centered marker
#' matrix times those effects, each trait then standardised to mean 0 and s.d. 1
#' over the hybrids with `scale()`. They are computed from the drawn effects
#' themselves, so "predicted" carries no prediction error here. The multi-trait
#' index, `ctx$index`, is formed from them by `build_ctx()` (@sec-ctx-built): each
#' trait is standardised over the $N$ hybrids (which leaves these already
#' standardised traits unchanged), the standardised traits are summed with the
#' weights given by its argument `weights`, and the sum is standardised again to
#' mean 0 and s.d. 1. The default weight is 1 for every trait. That is a modelling
#' choice: every trait is then read as higher-is-better, with equal weight per
#' standard deviation, and a trait to be lowered needs a negative weight or a
#' reversed sign. In this chapter `R` (the target correlation of the
#' marker effects), `B` (the matrix of marker effects) and `L` (the line genotype
#' matrix) are names of code objects, not the $\mathbf R$, $\mathbf B$ and $L$ of
#' @sec-notation, and $n_A$, $n_B$ count the lines of pool A and pool B, as they do in @sec-mating
#' (where the pool-A line is also the female).
#' 
## -----------------------------------------------------------------------------
R <- matrix(c(1, 0.3, -0.3,
              0.3, 1,  0.1,
             -0.3, 0.1, 1), 3, 3)
stopifnot(nrow(R) == cfg$n_traits)       # R is written for three traits
vr <- vanraden_G(M)
set.seed(cfg$seed + 99)
B <- matrix(rnorm(cfg$m * cfg$n_traits), cfg$m) %*% chol(R)
traits <- scale(vr$Z %*% B)
# numerical rank of Z: eigenvalues of Z Z' above the rounding level
# max(N, m) * eps * largest eigenvalue
ev <- eigen(tcrossprod(vr$Z), symmetric = TRUE, only.values = TRUE)[["values"]]
rank_Z <- sum(ev > max(dim(vr$Z)) * .Machine$double.eps * ev[1])
stopifnot(rank_Z == cfg$n_pool_A + cfg$n_pool_B - 2)

#' 
#' @tbl-trait-cor sets the realised correlations of the predicted traits beside
#' the target `R`.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-trait-cor
#| tbl-cap: "Target correlation `R` of the marker effects and realised correlation of the predicted traits over the hybrids, for each pair of traits; one draw of marker effects at the teaching scale."
ij <- which(upper.tri(R), arr.ind = TRUE)
fmt(data.frame(traits = paste(ij[, 1], "x", ij[, 2]),
               target = R[ij], realised = cor(traits)[ij]), 3)

#' 
#' The Cholesky step gives each row of `B`, the effects of one marker on the
#' `r cfg$n_traits` traits, covariance `R`. It does not make the realised trait
#' correlations equal `R`: they depart from it by up to
#' `r num(max(abs(cor(traits) - R)), 3)` in absolute value. The hybrid values are
#' linear combinations of the columns of the centred matrix `Z`, whose rank is
#' `r rank_Z` $= (n_A - 1) + (n_B - 1)$ for an additive A x B factorial, so each
#' realised correlation rests on one draw of effects projected onto `r rank_Z`
#' dimensions. The target is a property of the effect distribution, not of this
#' draw; how closely the realised correlations approach it on average over draws
#' was not measured here.
#' 
#' ::: {.callout-important}
#' ## What this simulation deliberately does not model
#' 
#' These predicted values are constructed from *known* marker effects, so they
#' carry no prediction error. Real genomic estimated breeding values (GEBVs) do.
#' The book therefore treats `ctx$index` as given throughout.
#' 
#' - *The optimum.* For a given candidate set and a given constraint on diversity,
#'   no selection made on estimated values can have a higher mean true index than
#'   the optimum computed on the known values, because the optimum maximises that
#'   index over every feasible selection. This is a statement about the optimum.
#' - *The heuristics.* The gains this book reports come from greedy,
#'   differential-evolution and local-search selections, which at the teaching scale are
#'   not certified optima (@sec-bound; `ocs_bound()` gives a valid upper bound, and
#'   `sel_exact()` does not converge there, @sec-oa). A feasible selection is not a bound: a
#'   selection made on estimates could exceed a heuristic's index on the known
#'   values, so a gain in `ctx$index` does not bound the gain that a selection on
#'   estimates could achieve.
#' - *Scope.* That statement about the optimum concerns the index only: it does
#'   not apply to the diversity metrics, which do not depend on the traits, nor to
#'   anything outside the additive model.
#' - *Additive only.* The additive model also carries no dominance, so it cannot
#'   express specific combining ability (@sec-heterosis-gca-sca models it; the
#'   caveats of @sec-case-study remain).
#' - *Prediction error is left open here.* @sec-genomic-prediction fits prediction
#'   models and hands their values to stage 1 for one trait on a candidate subset
#'   (@sec-genpred-handoff). That does not replace the `ctx$index` of this chapter:
#'   a selection made on it is a selection on known values.
#' :::
#' 
#' ## The two matrices, both built {#sec-ctx-built}
#' 
## -----------------------------------------------------------------------------
X <- M / 2
ctx <- build_ctx(X = X, f = molecular_coancestry(X), G = vr$G, traits = traits,
                 ped = ped, n_lines = nrow(L),
                 pool = rep(c("A", "B"), c(cfg$n_pool_A, cfg$n_pool_B)),
                 fL = molecular_coancestry(L / 2), cfg = cfg)

# the heterozygous fraction of hybrid (a, b) is 1 - fL[a, b] (inbred parents)
dev_G   <- abs(sum(ctx[["G"]])) / sum(abs(ctx[["G"]]))   # relative to sum |G|
dev_f   <- rel_dev(ctx[["f"]], tcrossprod(cbind(X, 1 - X)) / ncol(X))
dev_het <- rel_dev(rowMeans(ctx[["X"]] == 0.5),
                   1 - ctx[["fL"]][cbind(ped$a, ped$b)])
stopifnot(dev_G < tol_exact,
          min(ctx[["f"]]) >= 0, max(ctx[["f"]]) <= 1,
          dev_f < tol_exact, dev_het < tol_exact)

# simulate_data() builds the same ctx, apart from the column names of traits
ctx_sd <- simulate_data(book_cfg)
same <- setdiff(names(ctx), "traits")
stopifnot(identical(names(ctx_sd), names(ctx)),
          all(vapply(same, function(k)
            isTRUE(all.equal(ctx[[k]], ctx_sd[[k]], tolerance = tol_exact)),
            logical(1))),
          isTRUE(all.equal(unname(ctx[["traits"]]), unname(ctx_sd[["traits"]]),
                           tolerance = tol_exact, check.attributes = FALSE)))

#' 
## -----------------------------------------------------------------------------
#| include: false
cap_ctx <- sprintf("Size of the context `ctx` built in this chapter (N hybrids, m markers, number of lines) and the two properties checked on its matrices: the sum of the elements of VanRaden's $\\mathbf G$ (`G` in the code), printed in scientific notation because it is zero only up to rounding, and the range of the molecular coancestry $\\mathbf f$ (`f` in the code). The code asserts that the absolute value of that sum, divided by the sum of the absolute values of the elements, is below %s.", fmt_sci(tol_exact, 1))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-ctx-check
#| tbl-cap: !expr cap_ctx
knitr::kable(data.frame(
  quantity = c("N", "m", "n_lines", "sum(G)", "min(f)", "max(f)"),
  value = c(sprintf("%d", c(ctx[["N"]], ctx[["m"]], ctx[["n_lines"]])),
            fmt_sci(sum(ctx[["G"]]), 3),
            format(round(c(min(ctx[["f"]]), max(ctx[["f"]])), 4), nsmall = 4))),
  align = c("l", "r"))

#' 
#' @tbl-ctx-check shows the result. `sum(G)` is zero up to floating-point
#' rounding: it is `r fmt_sci(sum(ctx[["G"]]), 3)`, `r dev_txt(dev_G)` of the sum
#' of the absolute values of the elements of $\mathbf G$, and not exactly 0. It is zero because `vanraden_G()` centres the markers
#' on the sample frequencies of this very panel, `colMeans(M) / 2`, so that the
#' columns of $\mathbf Z$ sum to zero and $\mathbf 1'\mathbf G\mathbf 1 = 0$
#' (@eq-g-sum-zero); `G` here is the matrix of @eq-vanraden-g [@vanraden2008],
#' and the property belongs to this centring, not to the matrix at other
#' reference frequencies, where the sum need not vanish. `f` is inside $[0, 1]$,
#' the other property of @sec-coancestry, on this dataset. Two identities are
#' asserted with it (tolerance `r fmt_sci(tol_exact, 1)`): `f` equals
#' `tcrossprod(cbind(X, 1 - X)) / m` to `r dev_txt(dev_f)`, and the heterozygous
#' fraction of each hybrid equals `1 - fL[a, b]` to `r dev_txt(dev_het)`. The range
#' of `f` is nonetheless narrow and far from 0: `f` is identity in state, unrelated individuals are not
#' at 0 and its level is set by the marker panel (@sec-coancestry), so the
#' assertion `min(f) >= 0` is the weak property and the informative one is the
#' range printed in the table.
#' 
#' The context also stores three objects computed once, from the `r ctx[["N"]]`
#' hybrids, at construction, and not to be recomputed per scenario (@tbl-ctx-stored):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ctx-stored
#| tbl-cap: "The three objects stored once in `ctx` at construction: number of values (`p0` and `maf_pop` one per marker, `index` one per hybrid) and their range."
stored <- ctx[c("p0", "maf_pop", "index")]
fmt(data.frame(object = names(stored),
               "number of values" = vapply(stored, length, integer(1)),
               min = vapply(stored, min, numeric(1)),
               max = vapply(stored, max, numeric(1)),
               row.names = NULL, check.names = FALSE))
# p0 is the mean of the two pools' sampled line frequencies (L is coded 0/2)
dev_p0 <- rel_dev(ctx[["p0"]], (colMeans(L[a_ids, ]) + colMeans(L[b_ids, ])) / 4)
stopifnot(dev_p0 < tol_exact)

#' 
#' `p0` is the allele frequency vector of the candidate set, `colMeans(X)` over the
#' `r ctx[["N"]]` hybrids. It is the **base** against which `F_hom` and `F_drift`
#' are measured in @sec-genomic-era, and recomputing it per scenario would
#' silently zero out the historical memory of erosion. It is a sample quantity of
#' this draw: with equal pools and the complete factorial it is the mean of the
#' two pools' sampled line frequencies (asserted in the chunk of @tbl-ctx-stored, deviation `r dev_txt(dev_p0)`). It is therefore a different object from the
#' ancestral frequency $p^{*}_k$ of @eq-balding-nichols, which is never observed,
#' and from the pool frequencies $p_{Ak}$, $p_{Bk}$. `maf_pop` is the minor-allele
#' frequency of `p0`, `pmin(p0, 1 - p0)`, and `index` is the multi-trait index of
#' @sec-sim-traits, computed once.
#' 
#' ## The stage-1 contract in one call {#sec-sim-contract}
#' 
#' The construction of @sec-sim-lines to @sec-ctx-built is `simulate_data()`, which builds this chapter's `ctx` (the
#' elements are equal, except that `simulate_data()` names the columns of
#' `traits`; asserted after `ctx` is built). `stage1_simulate()` passes its `X`, `ped`, `traits` and `fL` to
#' `stage1_build()`, the function real data enter through:
#' 
## -----------------------------------------------------------------------------
cat(deparse(stage1_build), sep = "\n")

#' 
#' @tbl-st1-components lists what `stage1_simulate()` returns and @tbl-st1-hybrids
#' the first rows of its `hybrids` table.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-st1-components
#| tbl-cap: "Components of the object returned by `stage1_simulate()` at the teaching scale: class and dimensions of each (rows x columns for a matrix or data frame)."
st1 <- stage1_simulate(book_cfg)
data.frame(component = names(st1),
           class = vapply(st1, function(x) class(x)[1], character(1)),
           dimensions = vapply(st1, function(x) paste(dim(x), collapse = " x "),
                               character(1)),
           row.names = NULL)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-st1-hybrids
#| tbl-cap: "First three rows of `$hybrids` of the stage-1 object: hybrid id, the two parent lines (`line_A`, `line_B`; rows of `fL`) and the predicted traits, standardised."
fmt(head(st1$hybrids, 3))

#' 
#' For real data the same function is called with your own matrices. Apart from its
#' handling of `coding`, it checks only that the values of `X`,
#' after rescaling and ignoring missing calls, lie in $[0, 1]$, and that `X`, `ped`
#' and `traits` have the same number of rows. The caller has to guarantee the
#' following, none of which it checks:
#' 
#' - *Row correspondence.* Row $h$ of `X`, of `ped` and of `traits` describes the
#'   same hybrid; a table in another order is accepted.
#' - *Line identifiers.* `ped$a` and `ped$b` are numeric integers in a single
#'   numbering $1, \dots, L$ across both pools, so that a pool-A and a pool-B line
#'   never share an identifier, and identifier $i$ is row and column $i$ of `fL`.
#'   The largest identifier must be $L$, because `build_ctx_from_stage1()` takes the
#'   number of lines from it. The function applies `as.integer()` to both columns:
#'   a factor is replaced by its level codes, so factors with separate levels for
#'   each pool give overlapping codes, and character identifiers become `NA` with
#'   only a coercion warning. Pool B numbered again from 1 is accepted without
#'   complaint and, without `fL`, gives a wrong number of lines and wrong line-usage
#'   metrics; with `fL`, the pool coancestries stop with a non-conformable-matrix
#'   error.
#' - *Pool columns.* For every hybrid `ped$a` holds the pool-A parent and `ped$b`
#'   the pool-B parent, because `line_weights()` forms the pool-A weights from `a`
#'   and the pool-B weights from `b`. A pedigree with the two exchanged in some rows
#'   is accepted: with `fL`, `stage1_build()`, `gd_partition()` and `theta_pools()`
#'   run without error or warning, and the pool metrics then describe the two columns,
#'   not the two pools. With the exchange made in every second row of the simulated
#'   pedigree, $GD_{BS}$ of the whole candidate set falls below 1 % of its value and
#'   $\theta_{AB}$ changes.
#' - *No missing calls.* `NA` is kept in `X` and propagates into `f`: one missing
#'   call makes the whole row and column of that hybrid in `f` missing, and
#'   `stage2_select()` then stops with an error that does not name the cause. Impute
#'   or remove missing calls before this step.
#' - *Genotype values.* Only the range is checked, so a fractional value, such as an
#'   imputed dosage, is accepted although it is outside the 0/0.5/1
#'   contract of @tbl-stage1-contract.
#' - *Traits.* One numeric column per trait and no identifier column, which would be
#'   read as a trait; with the default weights every trait is taken as
#'   higher-is-better (@sec-sim-traits).
#' 
## -----------------------------------------------------------------------------
#| label: stage1-unchecked-inputs
# each requirement above, violated on the simulated hybrids
local({
  X0   <- st1[["X"]]
  ped0 <- data.frame(a = st1$hybrids$line_A, b = st1$hybrids$line_B)
  tr0  <- st1$hybrids[, grep("^trait", names(st1$hybrids)), drop = FALSE]
  ctx_of <- function(s, fL = NULL)
    build_ctx_from_stage1(s[["X"]], s[["f"]], s[["hybrids"]], fL)
  err <- function(expr) tryCatch({ expr; NA_character_ }, error = conditionMessage)
  idx <- seq_len(60)                       # any selection of hybrids

  # trait rows in another order: accepted, the index goes to the wrong hybrids
  s_perm <- stage1_build(X0, ped0, tr0[rev(seq_len(nrow(tr0))), ])
  stopifnot(!isTRUE(all.equal(ctx_of(s_perm)$index, ctx_of(st1)$index)))

  # pool B numbered again from 1, or factors with levels of their own per pool
  s_b1  <- stage1_build(X0, transform(ped0, b = b - book_cfg$n_pool_A), tr0)
  s_fac <- stage1_build(X0, data.frame(a = factor(ped0$a), b = factor(ped0$b)), tr0)
  stopifnot(identical(s_fac$hybrids, s_b1$hybrids),
            identical(range(s_b1$hybrids$line_A), range(s_b1$hybrids$line_B)),
            ctx_of(s_b1)$n_lines == book_cfg$n_pool_A,
            ne_parents(idx, ctx_of(s_b1)) != ne_parents(idx, ctx_of(st1)),
            identical(err(theta_pools(idx, ctx_of(s_b1, st1[["fL"]]))),
                      err(diag(2) %*% diag(3))))        # non-conformable

  # pool-A and pool-B parents exchanged in every second row: no error, no warning
  sw <- seq(2, nrow(ped0), 2)
  ped_sw <- ped0
  ped_sw[sw, c("a", "b")] <- ped0[sw, c("b", "a")]
  pools_of <- function(p) {
    cx <- ctx_of(stage1_build(X0, p, tr0, st1[["fL"]]), st1[["fL"]])
    all_h <- seq_len(nrow(p))
    c(gd_partition(all_h, cx), theta_pools(all_h, cx))
  }
  ref <- pools_of(ped0)
  swp <- tryCatch(pools_of(ped_sw), warning = identity, error = identity)
  stopifnot(is.numeric(swp), swp[["GD_BS"]] < 0.01 * ref[["GD_BS"]],
            !isTRUE(all.equal(swp[["theta_AB"]], ref[["theta_AB"]])))

  # character identifiers: NA, with a warning only
  w <- character(0)
  s_chr <- withCallingHandlers(
    stage1_build(X0, data.frame(a = paste0("A", ped0$a), b = paste0("B", ped0$b)), tr0),
    warning = function(e) { w <<- c(w, conditionMessage(e))
                            invokeRestart("muffleWarning") })
  stopifnot(length(w) > 0, is.na(s_chr$hybrids$line_A), is.na(s_chr$hybrids$line_B))

  # one missing call: row and column of that hybrid in f, then stage 2 stops
  X_na <- X0
  X_na[1, 1] <- NA
  s_na <- stage1_build(X_na, ped0, tr0)
  stopifnot(is.na(s_na$f[1, ]), is.na(s_na$f[, 1]), is.finite(s_na$f[-1, -1]),
            identical(err(stage2_select(s_na$X, s_na$f, s_na$hybrids, n_sel = 60,
                                        verbose = FALSE)),
                      err(if (NA) 1)))

  # a fractional genotype value is kept
  X_frac <- X0
  X_frac[1, 1] <- 0.37
  stopifnot(stage1_build(X_frac, ped0, tr0)$X[1, 1] == 0.37)
})

#' 
## -----------------------------------------------------------------------------
#| eval: false
# st1 <- stage1_build(
#   X      = hybrid_markers,   # N x m, coded 0/1/2 or 0/0.5/1
#   ped    = pedigree,         # data.frame with columns a, b
#   traits = predicted_traits, # N x n_traits
#   fL     = line_coancestry,  # optional
#   coding = "012"             # or "0-0.5-1"; NULL (default) auto-detects
# )

#' 
#' `stage1_build()` rescales 0/1/2 dosages to 0/0.5/1 before computing `f`. With
#' `coding = NULL` it infers the coding from the values present, ignoring missing
#' calls: any value above 1 means 0/1/2. That rule assumes a 0/1/2 matrix contains
#' at least one dosage-2 call. A matrix holding only 0 and 1 is ambiguous -- inbred
#' lines coded 0/0.5/1, or 0/1/2 dosages with no homozygote for the reference
#' allele -- and no rule applied to the values can resolve it; `stage1_build()` then
#' assumes 0/0.5/1 and warns. Declaring `coding` removes the assumption. On the
#' simulated hybrids, which contain dosage-2 calls, the two codings give the same
#' `f`:
#' 
## -----------------------------------------------------------------------------
#| label: coding-invariance
tr <- st1$hybrids[, grep("^trait", names(st1$hybrids))]
pd <- data.frame(a = st1$hybrids$line_A, b = st1$hybrids$line_B)
stopifnot(any(st1$X * 2 == 2),
          identical(stage1_build(st1$X, pd, tr)$f,
                    stage1_build(st1$X * 2, pd, tr)$f))

#' 
#' The ambiguous case: two hybrids at three markers, coded 0/1/2, with no
#' dosage-2 call. Auto-detection reads each 1 as a homozygote, so it returns the
#' coancestry of two inbred individuals that these hybrids are not; the declared coding returns the
#' coancestry computed directly from the 0/0.5/1 matrix (@tbl-coding-ambiguous).
#' 
## -----------------------------------------------------------------------------
#| label: coding-ambiguous
#| message: true
X_amb   <- rbind(c(0, 1, 1),
                 c(1, 0, 1))                 # 0/1/2 dosages, no dosage 2
ped_amb <- data.frame(a = 1:2, b = 3:4)
tr_amb  <- data.frame(trait1 = c(0, 0))
f_auto <- withCallingHandlers(
  stage1_build(X_amb, ped_amb, tr_amb)$f,
  warning = function(w) { message("warning: ", conditionMessage(w))
                          invokeRestart("muffleWarning") })
f_012  <- stage1_build(X_amb, ped_amb, tr_amb, coding = "012")$f
f_true <- molecular_coancestry(X_amb / 2)
stopifnot(isTRUE(all.equal(f_012, f_true)),
          !isTRUE(all.equal(f_auto, f_true)))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-coding-ambiguous
#| tbl-cap: "Molecular coancestry of the two hybrids of the ambiguous example (`f11`, `f22`: self-coancestries; `f12`: between them) as returned by `stage1_build()` with the coding auto-detected and with `coding = \"012\"` declared, and as computed directly by `molecular_coancestry()` on the matrix divided by 2."
fmt(data.frame(
  coding = c("auto-detected", "declared 012", "direct, X / 2"),
  f11 = c(f_auto[1, 1], f_012[1, 1], f_true[1, 1]),
  f22 = c(f_auto[2, 2], f_012[2, 2], f_true[2, 2]),
  f12 = c(f_auto[1, 2], f_012[1, 2], f_true[1, 2])))

#' 
#' ## What the candidate set looks like
#' 
#' @fig-candidate-pool shows two quantities of this candidate set: the index of the
#' candidates, which a selection raises, and the gene diversity of random subsets of
#' them, whose mean is the reference against which the diversity loss $\alpha$ of a
#' selection of the same size is measured (@sec-hybrid-programme, @sec-baseline).
#' 
## -----------------------------------------------------------------------------
#| include: false
n_sub <- 60                       # random-subset size, a typical n_sel
n_subsets <- 400
cap_cand <- sprintf("The candidate set at the teaching scale (%d + %d lines, %d A x B hybrids, %d markers). Left: histogram of the multi-trait selection index of the %d hybrids: the equally weighted sum of the standardised predicted traits (default `weights` of `build_ctx()`), re-standardised to mean 0 and s.d. 1. Right: histogram of the gene diversity of %d random subsets of %d hybrids, whose mean is the random-subset reference of the diversity loss at that size; dark vertical line: gene diversity of the whole candidate set.", book_cfg$n_pool_A, book_cfg$n_pool_B, ctx[["N"]], ctx[["m"]], ctx[["N"]], n_subsets, n_sub)
alt_cand <- sprintf("Two histograms. Left: the multi-trait index of the %d candidate hybrids. Right: gene diversity of %d random %d-hybrid subsets, with a dark vertical line for the whole candidate set lying to the right of the bulk of the distribution", ctx[["N"]], n_subsets, n_sub)

#' 
## -----------------------------------------------------------------------------
#| label: fig-candidate-pool
#| fig-width: 7
#| fig-cap: !expr cap_cand
#| fig-alt: !expr alt_cand
op <- par(mfrow = c(1, 2), mar = c(4.2, 4.2, 2.5, 1))
hist(ctx$index, breaks = 40, col = "grey85", border = "white",
     main = "multi-trait index", xlab = "index (s.d. units)")
gd_whole <- gene_diversity(seq_len(ctx$N), ctx)
set.seed(cfg$seed + 3)
gd_random <- replicate(n_subsets, gene_diversity(sample.int(ctx$N, n_sub), ctx))
# xlim must reach the whole-set value, which can lie beyond every subset
hist(gd_random, breaks = 30, col = "grey85", border = "white",
     xlim = range(gd_random, gd_whole),
     main = paste("GD of random subsets of", n_sub), xlab = "gene diversity")
abline(v = gd_whole, col = book_pal[["ink"]], lwd = 2)
stopifnot(gd_whole < par("usr")[2])      # the line is inside the plot region
par(op)

#' 
## -----------------------------------------------------------------------------
#| include: false
gd_mean  <- mean(gd_random)
gd_se    <- sd(gd_random) / sqrt(length(gd_random))
gd_loss  <- 100 * (gd_whole - gd_mean) / gd_whole
gd_z     <- (gd_whole - gd_mean) / gd_se

#' 
#' The dark vertical line is the gene diversity of the *whole* candidate set. It does not sit at the
#' centre of the distribution of random subsets of `r n_sub` -- it sits above it. Two
#' things are to be told apart. The first is systematic: the expected gene diversity
#' of a random subset of $n$ of the $N$ hybrids is below that of the whole set,
#' because in the group coancestry of a subset the self-coancestries, which on
#' average exceed the coancestries between different hybrids, carry the weight $1/n$
#' instead of $1/N$ (@eq-catalogue-bias in @sec-baseline). This is a consequence of
#' subset size, it has nothing to do with selection, and mistaking it for a loss is
#' the subject of @sec-baseline. The second is Monte Carlo error: the mean over a
#' finite number of drawn subsets only estimates that expectation.
#' @tbl-gd-baseline gives the gap from one set of `r n_subsets` random subsets, with
#' the Monte Carlo standard error of their mean. The gap is `r num(gd_z, 0)` of
#' those standard errors, so it is not produced by which subsets happened to be
#' drawn. That count grows with the square root of the number of subsets and does
#' not measure the size of the effect; on the scale of a single subset the gap is
#' `r num(gd_z / sqrt(n_subsets), 1)` standard deviations of the subsets, and
#' `r num(gd_loss, 2)` % of the whole-set value. @sec-baseline measures the same gap
#' on the same `ctx` with its own subsets, and the percentages differ only by the
#' draw of the subsets.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-gd-baseline
#| tbl-cap: "Gene diversity of the whole candidate set, mean gene diversity of the random subsets of @fig-candidate-pool with the Monte Carlo standard error of that mean (s.d. of the subsets / square root of their number), the apparent loss (the difference as a percentage of the whole-set value) and the gap in standard errors. One set of subsets, the one of @fig-candidate-pool."
# the sign of the bias: self-coancestries exceed, on average, the others
stopifnot(gd_whole > gd_mean,
          mean(diag(ctx[["f"]])) > mean(ctx[["f"]][upper.tri(ctx[["f"]])]))
knitr::kable(data.frame(
  quantity = c("GD, whole candidate set", "GD, mean of random subsets",
               "Monte Carlo s.e. of that mean", "apparent loss (%)",
               "gap / s.e."),
  value = c(sprintf("%.5f", c(gd_whole, gd_mean)), fmt_sci(gd_se, 2),
            sprintf("%.3f", gd_loss), sprintf("%.0f", gd_z))),
  align = c("l", "r"))

