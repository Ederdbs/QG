#' # A catalogue of diversity metrics {#sec-catalogue}
#' 
# 06-metric-catalogue -- standalone script of the chapter 06-metric-catalogue.qmd
# Book: https://ederdbs.github.io/QG/06-metric-catalogue.html
#
# Reproduces every analysis of the chapter, in order; the chapter text is kept
# as comments (#') so the script reads as the chapter does.
#
# Requirements: R >= 4.1 and the 'hybdiv' package (this repository's root):
#   install.packages('remotes'); remotes::install_github('Ederdbs/QG')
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
set.seed(41)
idx <- sample.int(ctx[["N"]], n_sel)

#' 
#' @sec-genomic-era separated two lenses on one selection, $F_{hom}$ and
#' $F_{drift}$, and read both against a resampled null of random subsets before that
#' null had been defined. This chapter is where the catalogue of metrics is defined
#' once, where the baseline of that null is derived (@sec-baseline), and where eight
#' of them, those two lenses included, are read against it (@tbl-catalogue-z in
#' @sec-catalogue-null, which also lists the metrics it does not read against it). It also
#' settles what "no loss" means, which turns out to be less obvious than it sounds.
#' 
#' Every metric in the catalogue is called the same way, `f(idx, ctx)`, except the
#' allelic-richness count $A_{\text{ret}}$, which takes a set of lines (@sec-richness).
#' Most return a scalar; `theta_pools()`, `gd_partition()`, `ne_lines_pool()` and
#' `freq_metrics()` return a named vector, the components of a decomposition. That
#' uniform call is what makes the scalar metrics interchangeable inside an optimiser and
#' what lets @sec-choosing benchmark them against each other on equal terms. It does not
#' mean that they read the same object, and this chapter keeps four inputs apart
#' (@sec-coancestry gives the convention):
#' 
#' - **the molecular coancestry matrix** `ctx[["f"]]`: `theta_group()`,
#'   `gene_diversity()`, `status_number()`, `mean_offdiag()`, `ene()`, `ane()`,
#'   `eff_dim()`, and the `GD_WI_hyb` column of `gd_partition()`;
#' - **the marker frequencies of the selection**, `colMeans(ctx[["X"]][idx, ])`, with
#'   the frozen base `ctx[["p0"]]` for the two lenses: `theta_from_freq()`,
#'   `he_nei()`, `alleles_lost()`, $F_{hom}$ and $F_{drift}$ (`freq_metrics()` returns
#'   these with `cov_diag` and `rare_retained`, defined in @sec-era-step2 and @sec-era-step3,
#'   not repeated here);
#' - **the pedigree**, `ctx[["ped"]]`, which says which lines parent each hybrid:
#'   `ne_parents()`, `ne_lines_pool()`;
#' - **the line coancestry** `ctx[["fL"]]`, molecular coancestry between lines,
#'   weighted by the line usage that the pedigree gives: `theta_pools()` and
#'   `gd_partition()`.
#' 
#' Only the first group reads the hybrid-level matrix $\mathbf{f}$, and a centred
#' matrix stored in its place would reach only that group (@sec-coancestry).
#' 
#' ## Group coancestry, and the off-diagonal problem
#' 
#' The group coancestry [@cockerham1967] of a set $S$ of $n$ individuals is the
#' mean of **all** $n^2$ elements, diagonal included. @caballero2002 [p. 290]
#' average over all pairs of individuals and cite @cockerham1967 for it (Cockerham's
#' own text was not checked here):
#' 
#' $$\theta_S = \frac{1}{n^2}\sum_{i \in S}\sum_{j \in S} f_{ij}
#'             = \frac{1}{n^2}\,\mathbf{1}'\mathbf{f}_S\mathbf{1}.$$ {#eq-catalogue-theta}
#' 
#' It is the probability that two alleles sampled at random *from the whole set*
#' are identical -- including the possibility that both come from the same
#' individual. That is why the diagonal enters: it is the chance of sampling the
#' same individual twice, which is entirely real when the set is used as a crossing
#' pool.
#' 
#' Splitting the diagonal mean $\bar f_d$ from the off-diagonal mean $\bar f_o$ of
#' @eq-catalogue-theta,
#' 
#' $$\theta_S = \frac{\bar f_d}{n} + \frac{n-1}{n}\,\bar f_o .$$ {#eq-catalogue-split}
#' 
#' So the off-diagonal mean -- the metric many programmes already report -- is one
#' of two terms. When $\bar f_d$ varies little across individuals, which is the
#' case in an all-F1 population, the two rank almost identically
#' (@tbl-catalogue-offdiag).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-offdiag
#| tbl-cap: "Group coancestry $\\theta_S$ (@eq-catalogue-theta, `theta_group()`) and the off-diagonal mean $\\bar f_o$ (`mean_offdiag()`). Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. The chunk asserts @eq-catalogue-split on every selection with `all.equal()`. Dimensionless, five decimals."
# w = 0.001: the index is in s.d. units and a theta step is ~1e-5, so w = 1
# already reproduces truncation; 0.001 is a genuine trade-off point.
set.seed(42)
sels <- list(random     = sel_random(ctx, n_sel),
             trunc_cap  = sel_truncation_cap(ctx, n_sel),
             greedy_w   = sel_greedy(ctx, n_sel, w = 0.001),
             greedy_div = sel_greedy(ctx, n_sel, w = 0),
             truncation = sel_truncation(ctx, n_sel))
# the scale stated in this chapter's table captions
stopifnot(n_sel == 60, ctx[["N"]] == 625, ctx$n_lines == 50, ctx$m == 2000)

# @eq-catalogue-split on every selection
stopifnot(all(vapply(sels, function(s) {
  fS <- ctx[["f"]][s, s, drop = FALSE]; n <- length(s)
  isTRUE(all.equal(theta_group(s, ctx),
                   mean(diag(fS)) / n + (n - 1) / n * mean(fS[upper.tri(fS)])))
}, logical(1))))

cmp <- t(sapply(sels, function(s)
  c(theta = theta_group(s, ctx), offdiag = mean_offdiag(s, ctx))))
rank_cor <- cor(cmp[, "theta"], cmp[, "offdiag"], method = "spearman")
fmt(as.data.frame(cmp), 5)

#' 
#' Over the five selections the Spearman rank correlation between $\theta_S$ and
#' $\bar f_o$ is `r fmt(rank_cor, 3)`; five points are a check of the ordering,
#' not an estimate of the correlation.
#' 
#' On these five selections the off-diagonal mean ranks the sets as $\theta_S$ does,
#' under the condition stated above (little variation of $\bar f_d$); this chapter does
#' not show that it does so when that condition fails. What it does not give you is an
#' interpretable scale or a defensible baseline -- which is what the rest of this
#' chapter supplies.
#' 
#' ## Gene diversity: $\theta$ and $H_e$ are the same quantity {#sec-identity}
#' 
#' This is the result that simplifies everything downstream. Write $x_{ik} \in \{0, 0.5, 1\}$
#' for the marker value of individual $i$ at marker $k$, one of $m$ markers.
#' Starting from @eq-catalogue-theta, insert $f_{ij} = m^{-1}\sum_k[x_{ik}x_{jk} +
#' (1-x_{ik})(1-x_{jk})]$ (@eq-f-molecular) and swap the order of summation. Each
#' marker contributes two double sums, and each factors:
#' 
#' $$\frac{1}{n^2}\sum_i\sum_j x_{ik}x_{jk}
#'   = \Big(\frac{1}{n}\sum_i x_{ik}\Big)^2 = \bar p_k^2,
#'   \qquad
#'   \frac{1}{n^2}\sum_i\sum_j (1-x_{ik})(1-x_{jk}) = (1 - \bar p_k)^2 = \bar q_k^2,$$
#' 
#' with $\bar p_k$ the **group's** allele frequency and $\bar q_k = 1 - \bar p_k$. Hence
#' 
#' $$\theta_S = \frac{1}{m}\sum_k \big(\bar p_k^2 + \bar q_k^2\big),$$ {#eq-catalogue-theta-freq}
#' 
#' and $GD_S = 1 - \theta_S = m^{-1}\sum_k 2\,\bar p_k \bar q_k \equiv H_e$, which is
#' @eq-hp-gd: Nei's gene diversity [@nei1973] in its plug-in form, at the set's own
#' frequencies and without the $2n/(2n-1)$ small-sample correction. **Group coancestry and
#' expected heterozygosity are not two independent checks. They are one quantity
#' written two ways.** @tbl-catalogue-identity gives both pairs for one random subset.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-identity
#| tbl-cap: "The identity of @eq-catalogue-theta-freq on one random subset `idx` of $n$ = 60 hybrids (`set.seed(41)`) of the $N$ = 625 of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1). theta, via_submatrix: `theta_group()`, the mean of the $60 \\times 60$ submatrix of $\\mathbf{f}$; theta, via_frequency: `theta_from_freq()`, $m^{-1}\\sum_k(\\bar p_k^2 + \\bar q_k^2)$; difference: the first minus the second, in scientific notation; GD: `gene_diversity()`; He_Nei: `he_nei()`. Dimensionless, six decimals except the difference. The chunk asserts both equalities with `all.equal()`."
stopifnot(isTRUE(all.equal(theta_group(idx, ctx), theta_from_freq(idx, ctx))),
          isTRUE(all.equal(gene_diversity(idx, ctx), he_nei(idx, ctx))))
d_theta <- theta_group(idx, ctx) - theta_from_freq(idx, ctx)
data.frame(quantity = c("theta, via_submatrix", "theta, via_frequency",
                        "difference", "GD", "He_Nei"),
           value = c(sprintf("%.6f", c(theta_group(idx, ctx), theta_from_freq(idx, ctx))),
                     sprintf("%.1e", d_theta),
                     sprintf("%.6f", c(gene_diversity(idx, ctx), he_nei(idx, ctx)))))

#' 
#' The chunk asserts both equalities with `all.equal()` at its default relative
#' tolerance, $1.5 \times 10^{-8}$; the size of the printed difference is
#' `r if (d_theta == 0) "exactly 0" else fmt_sci(abs(d_theta))`.
#' This equality is the implementation's strongest sanity check.
#' If it fails, `f` is centered, rescaled, or built on the wrong marker coding.
#' 
#' Three practical consequences:
#' 
#' 1. One fewer metric to justify to a technical committee.
#' 2. "Losing 5 % of diversity" acquires an exact meaning: $GD_S$ is 5 % below the
#'    expected heterozygosity of a random subset of the same size (@sec-baseline), not 5 %
#'    of the set's own.
#' 3. Two computation routes with the same answer and very different costs. The
#'    matrix route is $O(n^2)$; the frequency route is $O(nm)$. For $n = 200$ and
#'    $m = 25000$ that is forty thousand operations against five million.
#'    The timings of both are in @tbl-catalogue-timing, at this chapter's scale.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-timing
#| tbl-cap: "Time per call, in microseconds, of the two routes to $\\theta_S$ on `idx` ($n$ = 60 hybrids of the $N$ = 625 of the teaching scale, 2000 markers): `theta_group()` (matrix route) and `theta_from_freq()` (frequency route); ratio is frequency over matrix. One timing run at render, by `bench_us()` with repetitions multiplied by 4 until the total exceeds 0.4 s; not replicated, so with no measure of dispersion, and machine-dependent. Microseconds, two decimals."
# adaptive repetitions: a fixed count is quantised by the clock (cf. bench_us()
# in book/scripts/regenerate.R)
bench_us <- function(f, target = 0.4) {
  r <- 50L
  repeat {
    t <- system.time(for (i in seq_len(r)) f())[["elapsed"]]
    if (t > target || r > 2e6) return(1e6 * t / r)
    r <- r * 4L
  }
}
us_matrix    <- bench_us(function() theta_group(idx, ctx))
us_frequency <- bench_us(function() theta_from_freq(idx, ctx))
stopifnot(us_frequency > us_matrix)   # the sentence below reads the ratio as above 1
fmt(data.frame(quantity = c("us_matrix", "us_frequency", "ratio"),
               value = c(us_matrix, us_frequency, us_frequency / us_matrix)), 2)

#' 
#' At this chapter's scale ($n < m$) the matrix route is the cheaper of the two, as
#' $O(n^2)$ against $O(nm)$ says: on the run of @tbl-catalogue-timing the frequency route
#' took `r fmt(us_frequency / us_matrix, 1)` times the time of the matrix route (one
#' unreplicated run). @sec-collapse gives a line-level route; whether that one is cheaper
#' than the matrix route depends on $n$ (@sec-choosing-cost).
#' 
#' ## Status number $N_s$ {#sec-ns}
#' 
#' @lindgren1997 express group coancestry on the scale of individual counts:
#' 
#' $$N_s = \frac{1}{2\theta_S}.$$ {#eq-catalogue-ns}
#' 
#' $N_s$ reads as a head count only on coancestry measured against a base
#' population, in which unrelated non-inbred individuals have coancestry 0 with each
#' other and $1/2$ with themselves: a set of $n$ of them has $\theta_S = 1/(2n)$ and
#' $N_s = n$. Molecular $\mathbf{f}$ is identity in state and is not measured against
#' such a base: unrelated individuals sit at a floor set by the marker frequencies, not
#' at 0 (@sec-coancestry, @eq-hp-ibs-ibd). By @eq-catalogue-theta-freq,
#' $\theta_S = m^{-1}\sum_k(\bar p_k^2 + \bar q_k^2)$, and
#' $\bar p_k^2 + \bar q_k^2 \ge 1/2$ at every biallelic locus, so on $\mathbf{f}$
#' $\theta_S \in [1/2, 1]$ and $N_s \in [1/2, 1]$ for every set. Here $N_s$ is a
#' monotone decreasing rescaling of $\theta_S$, not a number of individuals. The
#' two edge cases are the two bounds (@tbl-catalogue-ns-edge):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-ns-edge
#| tbl-cap: "The two bounds of $\\theta_S$ and $N_s$ (@eq-catalogue-ns) on five individuals, from `theta_group()` and `status_number()` applied to a synthetic $5 \\times 5$ matrix substituted for $\\mathbf{f}$ (no simulated data): all elements 1/2 (every group frequency 0.5, $\\theta_S$ at its lower bound) and all elements 1 (all individuals identical and homozygous, $\\theta_S$ at its upper bound). Dimensionless, three decimals."
fake <- ctx
fake[["f"]] <- matrix(0.5, 5, 5)      # every group frequency 0.5: theta at its lower bound
lo <- c(theta = theta_group(1:5, fake), Ns = status_number(1:5, fake))
fake[["f"]] <- matrix(1, 5, 5)        # all identical and homozygous: theta at its upper bound
hi <- c(theta = theta_group(1:5, fake), Ns = status_number(1:5, fake))
fmt(data.frame(case = c("all f = 0.5", "all f = 1"), rbind(lo, hi), row.names = NULL), 3)

#' 
#' Five individuals give $N_s = 1$ at the lower bound and $N_s = 1/2$ at the upper, not 5. The five selections of this chapter fall
#' between `r fmt(min(sapply(sels, status_number, ctx = ctx)), 3)` and
#' `r fmt(max(sapply(sels, status_number, ctx = ctx)), 3)`.
#' 
#' ::: {.callout-warning}
#' ## $N_s$ is a descriptor, not a drift projection
#' 
#' @toro2020 report, in their abstract, that under optimal molecular management
#' diversity increases in the early generations, so that the effective population size
#' takes negative values, and that in the long term it does not reach an asymptote and
#' behaves unpredictably. Only the abstract was read for this chapter; the abstract does
#' not name the formula, and reading that size as the **rate-based** effective size
#' $N_e = 1/(2\Delta F)$ (@eq-era-rate) is this book's gloss.
#' 
#' This does not invalidate $N_s$. $N_s$ is a monotonic reparametrisation of
#' $\theta$ -- a *static descriptor of a set* -- while the rate-based $N_e$ is a *rate between
#' generations*. Use $N_s$ to compare sets; do not extrapolate it to project future
#' drift. For the same reason, do not substitute the linkage-disequilibrium $N_e$
#' here: that estimates population history, not the composition of a selected
#' sample.
#' :::
#' 
#' And, from @sec-genomic-era: $\theta$ tracks homozygosity, not drift. $GD$ and
#' $N_s$ describe the expected heterozygosity $H_e$ of the merged set at its own
#' frequencies (@eq-hp-gd). That is not the heterozygosity the F1s carry. For inbred
#' parent lines (assumption A2, @sec-era-programme) and the complete factorial of the
#' selected lines at their usage weights the expected F1 heterozygosity is
#' $GD_T + GD_{BS}$ (@eq-het-theta-ab, @sec-hybrid-programme), and the heterozygosity of
#' the pairs actually kept is $2\,GD_{WI\text{-}hyb}$, which a selection can move
#' against $GD$. In @tbl-catalogue-gd-partition, from the random subset of this chapter
#' to truncation, $GD$ goes from
#' `r fmt(gene_diversity(sels[["random"]], ctx), 4)` to
#' `r fmt(gene_diversity(sels[["truncation"]], ctx), 4)` while `GD_WI_hyb` goes from
#' `r fmt(gd_partition(sels[["random"]], ctx)[["GD_WI_hyb"]], 4)` to
#' `r fmt(gd_partition(sels[["truncation"]], ctx)[["GD_WI_hyb"]], 4)`; this is one
#' founder draw and one random subset. @sec-genomic-era measures the sign of the
#' truncation selection's realised F1 heterozygosity against a random-subset null on
#' twenty founder draws and finds no consistent sign (@tbl-era-seeds-z). $GD$ is
#' therefore not a measure of next season's hybrid vigour, which needs the F1s' own
#' heterozygosity and dominance at the loci that matter (@sec-heterosis), not the
#' coancestry among candidates. $GD$ and $N_s$ also do not certify that allele
#' frequencies are moving as unmanaged drift would have moved them, which matters
#' more across multiple recurrent cycles than for a single round of hybrid selection.
#' 
#' ## Effective number of parents {#sec-catalogue-neparents}
#' 
#' A metric independent of $\mathbf{f}$, computed purely from the pedigree. With
#' $p_i$ the frequency with which line $i$ appears as a parent among the selected
#' hybrids,
#' 
#' $$N_{e,\text{par}} = \frac{1}{\sum_i p_i^2},$$ {#eq-catalogue-ne-par}
#' 
#' the reciprocal of Simpson's concentration index $\sum_i p_i^2$ [@simpson1949]
#' (here $p_i = k_i/(2n)$, the $w_a$ of @sec-choosing, so the same number is $1/\sum_a w_a^2$ there);
#' the founder equivalents of @lacy1989 are attributed the same form over founder
#' contributions (the 1989 paper was not available here; the form is taken from
#' secondary sources, not checked against it). It captures what coancestry can blur: in a
#' hypothetical set of 200 hybrids that draws on only 12 lines, $\theta$ can be
#' acceptable if those 12 happen to be genetically distant from each other. The case
#' is constructed, not computed here.
#' @tbl-catalogue-ne-par gives it for the five selections. It is bounded above by
#' the number of lines, `r ctx$n_lines`, a bound reached only if every line is used
#' equally often.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-ne-par
#| tbl-cap: "Effective number of parents $N_{e,\\text{par}}$ (@eq-catalogue-ne-par), from `ne_parents()`, over the usage of the 50 parent lines among the selected hybrids. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. Number of lines, two decimals."
fmt(data.frame(Ne_parents = sapply(sels, ne_parents, ctx = ctx)), 2)

#' 
#' In relative terms, truncation reduces $N_{e,\text{par}}$ by
#' `r fmt(100 * (1 - ne_parents(sels[["truncation"]], ctx) / ne_parents(sels[["random"]], ctx)), 1)` %
#' of the random set's value and raises $\theta$ by
#' `r fmt(100 * (theta_group(sels[["truncation"]], ctx) / theta_group(sels[["random"]], ctx) - 1), 2)` %.
#' On the z scale of @tbl-catalogue-z the order reverses on this founder draw,
#' because $\theta$ varies far less among random subsets than $N_{e,\text{par}}$ does
#' (@sec-catalogue-null gives the two coefficients of variation;
#' @tbl-catalogue-seeds-z counts the draws, of twenty, on which the order reverses). The cost of
#' $N_{e,\text{par}}$ is a `tabulate` call, which makes it a natural second metric to compute
#' inside an optimiser alongside $\theta$ -- and @sec-choosing-recommendation recommends it there.
#' 
#' ## Allelic richness {#sec-richness}
#' 
#' $\theta$ and $H_e$ are averages across markers and are dominated by
#' intermediate-frequency alleles. A lost rare allele barely moves them, yet in a
#' closed population, with no reintroduction from outside germplasm, the loss is
#' irreversible. @lopezcortegano2019 (pp. 1-2) relate expected heterozygosity to the
#' short-term response to selection and allelic diversity, which is more sensitive to
#' bottlenecks, to the long-term one. So count markers that were polymorphic in the candidate set
#' and became rare or fixed in the selection, with MAF the minor allele frequency
#' in the selection $(S)$ or in the whole candidate set of $N$ hybrids (pop, the `maf_pop` of the context):
#' 
#' $$A_{\text{lost}} = \#\{k : \text{MAF}^{(S)}_k < 0.05 \wedge
#'                             \text{MAF}^{(\text{pop})}_k \ge 0.05\}.$$ {#eq-catalogue-alleles-lost}
#' 
#' @tbl-catalogue-alleles-lost counts $A_{\text{lost}}$ for the five selections.
#' 
## -----------------------------------------------------------------------------
#| label: red-cache
# cached external data (no producer in this repository): read, not regenerated
red <- read.csv(book_data("metric_redundancy.csv"))
rho_red <- sapply(c("alleles_lost_MAF", "Ne_parents", "eff_dim"), function(v)
  cor(red[["theta"]], red[[v]], method = "spearman"))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-alleles-lost
#| tbl-cap: "Markers lost, $A_{\\text{lost}}$ (@eq-catalogue-alleles-lost), from `alleles_lost()` with MAF threshold 0.05, out of 2000 markers. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. Count of markers."
fmt(data.frame(alleles_lost = sapply(sels, alleles_lost, ctx = ctx)), 0)

#' 
#' This section's title covers two different counts, and the chapters that use the second
#' one (@sec-choosing and @sec-stages, with the notation row in @sec-notation) call it "allelic richness". $A_{\text{lost}}$ counts *markers* by the
#' minor allele frequency of the selected hybrids against a threshold. The other count,
#' the *marker alleles retained*, has no threshold and no frequency: for a set $S_L$ of
#' inbred lines (assumption A2) with line genotype matrix $\mathbf{G}^L$ coded 0/1
#' (@sec-notation), it is the number of the $2m$ marker alleles carried by at least one line of
#' $S_L$,
#' 
#' $$A_{\text{ret}}(S_L) = \sum_{k=1}^{m}\Big[\,\mathbf{1}\{\exists\, i \in S_L : G^L_{ik} = 1\}
#'   + \mathbf{1}\{\exists\, i \in S_L : G^L_{ik} = 0\}\Big], \qquad m \le A_{\text{ret}} \le 2m,$$ {#eq-catalogue-alleles-retained}
#' 
#' with $\mathbf{1}\{\cdot\}$ the indicator and $m$ the number of markers; the lower bound
#' holds because every marker contributes at least one allele for a non-empty $S_L$. It is
#' the package's definition, `alleles_retained()` and its bitset route
#' `alleles_retained_fast()`, not an equation from a paper. In @sec-choosing and @sec-stages "allelic
#' richness" means $A_{\text{ret}}$ except where this section's $A_{\text{lost}}$ is named; other
#' chapters use the term in other senses (@sec-subdivided, the allelic diversity of
#' @caballero2002; @sec-plant-literature, values reported by the studies it reviews).
#' Whether the two carry the same information was not examined.
#' 
#' The redundancy analysis of @sec-choosing does not single `alleles_lost` out as
#' non-redundant with $\theta$. That analysis is **cached external data**:
#' `metric_redundancy.csv` has no producer in this repository, is not regenerated by
#' any script here, and nothing in this chapter reproduces it. Read from the file, the
#' Spearman correlation with $\theta$ over its `r nrow(red)` selections is
#' `r fmt(rho_red[["alleles_lost_MAF"]], 3)` for `alleles_lost_MAF`,
#' `r fmt(rho_red[["Ne_parents"]], 3)` for `Ne_parents` and
#' `r fmt(rho_red[["eff_dim"]], 3)` for `eff_dim`. @sec-choosing tabulates, for each metric,
#' the rank variation left after regressing on $\theta$ (@tbl-redundancy-residual):
#' allelic richness ($A_{\text{ret}}$, @eq-catalogue-alleles-retained), E-NE, A-NE and between-pool
#' coancestry keep more than half of it, and `alleles_lost` keeps about a third, as
#' much as $N_{e,\text{par}}$ does. On that analysis the rank correlation of `alleles_lost` with $\theta$ is
#' `r fmt(rho_red[["alleles_lost_MAF"]], 3)` ($\rho^2 =$
#' `r fmt(rho_red[["alleles_lost_MAF"]]^2, 2)`), strong but short of a monotone relation, so the case for tracking it rests on the argument at the head of this section, that a lost rare
#' allele barely moves $\theta$, and on the result of @lopezcortegano2019 reported in @sec-richness. It
#' does not rest on the redundancy analysis. That analysis does not include `F_drift`
#' or `F_hom`, so it says nothing about them; of the metrics in @tbl-catalogue-z,
#' `F_drift` separates truncation from random subsets most strongly on this draw.
#' 
#' @lopezcortegano2019 compared, in a subdivided simulated population, strategies
#' maximising *expected heterozygosity* ($H_T$, the same family as $GD$) against
#' strategies maximising *allelic diversity* ($A_T$). Maximising $A_T$ retained
#' more alleles **and** controlled molecular inbreeding better than maximising
#' $H_T$, except when all the weight of the optimisation is placed on the
#' within-subpopulation component, where maximising $H_T$ controlled molecular
#' inbreeding best while still retaining fewer alleles. Their markers are
#' multiallelic haplotypes of single-nucleotide polymorphisms (SNP), not the biallelic markers whose minor-allele-frequency
#' threshold defines $A_{\text{lost}}$, so the result is read here as direction, not
#' as a number to transfer.
#' 
#' The explanation the paper gives depends on the structure of the population. For a
#' single undivided population it cites @fernandez2004, as reported there:
#' maximising heterozygosity leads alleles toward intermediate frequencies, which
#' reduces the chance that rare alleles are lost by drift, so that in undivided
#' populations maximising $H_T$ can serve both heterozygosity and allele number; in
#' that undivided case the allele-count method kept some rare alleles at low
#' frequencies, where they were more likely to be lost eventually. For subdivided
#' populations it reports instead that maximising global heterozygosity comes at the
#' cost of more homozygosity in each subpopulation, at least in the short term, and of
#' a substantial loss of alleles. This chapter offers no mechanism beyond that
#' report: the step from "frequencies pushed toward 0.5" to a later loss of alleles
#' under heterozygosity management in the subdivided case is not in the paper and is
#' not tested here.
#' 
#' Their recommendation for structured conservation programmes was to make $A_T$,
#' not $H_T$, the primary target. In this pipeline's terms: `alleles_lost` deserves
#' a place next to $\theta$ as a *tracked outcome*, not only as a post-hoc sanity
#' check, whenever the selection feeds several future cycles rather than a single
#' hybrid release.
#' 
#' ## Distances: E-NE and A-NE
#' 
#' @odong2013 proposed, and Core Hunter 3 [@debeukelaer2018] implements, two
#' measures, entry-to-nearest-entry (E-NE) and accession-to-nearest-entry (A-NE)
#' distances, capturing opposite aspects that $\theta$ alone cannot separate. Core
#' Hunter 3 computes them on its own marker distances; this book uses
#' $\eta_{ij} = 1 - f_{ij}$:
#' 
#' $$\text{E-NE} = \frac{1}{n}\sum_{i \in S} \min_{j \in S,\, j \ne i} \eta_{ij},
#'   \qquad
#'   \text{A-NE} = \frac{1}{N}\sum_{i=1}^{N} \min_{j \in S} \eta_{ij},$$ {#eq-catalogue-ene-ane}
#' 
#' with $N$ the number of candidates.
#' 
#' - **E-NE** measures **non-redundancy within the
#'   selection**. It distinguishes "200 individuals spread out" from "100
#'   near-identical pairs spread out" -- configurations that can share the same
#'   $\theta$.
#' - **A-NE** measures **representativeness of the
#'   candidate set**. It detects a selection that optimises $\theta$ by concentrating
#'   in one region of genetic space and ignoring the rest.
#' 
#' @tbl-catalogue-ene-ane gives both for the five selections of this chapter.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-ene-ane
#| tbl-cap: "E-NE and A-NE (@eq-catalogue-ene-ane) with $\\eta_{ij} = 1 - f_{ij}$, as computed by `ene()` and `ane()`. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. E-NE: higher means less redundancy within the selection; A-NE: lower means better representation of the 625 candidates. Distances are dimensionless, four decimals."
fmt(t(sapply(sels, function(s) c(ENE = ene(s, ctx), ANE = ane(s, ctx)))), 4)

# A-NE with the self-distance set to 0 (Odong et al. 2013), for comparison
ane_odong <- vapply(sels, function(s) {
  d <- 1 - ctx[["f"]][, s, drop = FALSE]
  d[cbind(s, seq_along(s))] <- 0
  mean(apply(d, 1, min))
}, numeric(1))
ane_pkg <- vapply(sels, ane, numeric(1), ctx = ctx)
ane_gap <- ane_pkg - ane_odong
stopifnot(all(ane_gap >= 0))
# the gap in general, and how often the self-distance is the nearest entry
ane_gap_formula <- vapply(sels, function(s) {
  d <- 1 - ctx[["f"]][s, s, drop = FALSE]
  sum(apply(d, 1, min)) / ctx[["N"]]
}, numeric(1))
stopifnot(isTRUE(all.equal(ane_gap, ane_gap_formula)))
n_self_nearest <- vapply(sels, function(s) {
  d <- 1 - ctx[["f"]][s, s, drop = FALSE]; o <- d; diag(o) <- Inf
  sum(diag(d) <= apply(o, 1, min))
}, numeric(1))
stopifnot(all(n_self_nearest == n_sel),     # the self-distance is the nearest entry
          isTRUE(all.equal(ane_gap, vapply(sels, function(s)
            sum(1 - diag(ctx[["f"]])[s]) / ctx[["N"]], numeric(1)))))

#' 
#' Note the direction: A-NE is a distance to the *nearest selected entry*, so
#' **lower is better** for representativeness.
#' 
#' `ane()` departs from @odong2013 in one term of @eq-catalogue-ene-ane. There an accession that is itself in
#' the selection is its own nearest entry at distance 0; here
#' $\eta_{ii} = 1 - f_{ii} > 0$ for every heterozygous hybrid, so each selected
#' individual contributes the smaller of its self-distance and its distance to the
#' nearest other selected hybrid, instead of 0; the gap is
#' $N^{-1}\sum_{i \in S}\min_{j \in S}\eta_{ij}$ (asserted). On these data the self-distance
#' is the smaller one for all 60 selected hybrids of each of the five selections (asserted), so
#' the gap equals $N^{-1}\sum_{i \in S}\eta_{ii}$. Over these five
#' selections the self-distance-zero version is lower by
#' `r fmt(min(ane_gap), 4)` to `r fmt(max(ane_gap), 4)`, a near-constant shift, which is why
#' the ranking of the five selections is
#' `r if (identical(rank(ane_pkg), rank(ane_odong))) "unchanged" else "changed"`; with
#' another $\mathbf{f}$ the shift need not be near-constant, and this was not examined.
#' The package keeps its definition so that the z-scores of @tbl-catalogue-z, computed
#' in this chapter, and the optimisation chapters that call `ane()` stay on one
#' definition. The cached redundancy analysis of @sec-choosing is external data without
#' a producer in this repository, so this chapter cannot say which definition of A-NE
#' it used.
#' 
#' ## Effective dimensionality
#' 
#' Over the eigenvalues $\gamma_i$ of the double-centered submatrix,
#' 
#' $$D_{\text{eff}} = \frac{(\sum_i \gamma_i)^2}{\sum_i \gamma_i^2}$$ {#eq-catalogue-deff}
#' 
#' has the form of the participation ratio, a term from the physics of localised
#' vibrational modes (the attribution to @belldean1970 is not checked: the paper
#' could not be opened) applied here to eigenvalues. It counts
#' how many independent directions of genetic variation remain: 1 if all
#' variation lies on a single axis, $n - 1$ if spread evenly over the $n - 1$
#' dimensions that double-centering leaves. @tbl-catalogue-deff gives it for the
#' five selections.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-deff
#| tbl-cap: "Effective dimensionality $D_{\\text{eff}}$ (@eq-catalogue-deff), from `eff_dim()`, on the double-centered $60 \\times 60$ submatrix of $\\mathbf{f}$, so at most 59. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. The chunk also asserts the Rayleigh bound on the uncentered submatrix discussed below and computes the rank correlations with $\\theta_S$ over 300 random subsets (seed 3) given in the text. Number of dimensions, two decimals."
fmt(data.frame(D_eff = sapply(sels, eff_dim, ctx = ctx)), 2)

# leading eigenvalue of the raw submatrix against n * theta (Rayleigh bound)
lead_ratio <- sapply(sels, function(s)
  eigen(ctx[["f"]][s, s], symmetric = TRUE, only.values = TRUE)$values[1] /
    (length(s) * theta_group(s, ctx)))
stopifnot(all(lead_ratio >= 1 - 1e-12))

# the uncentered participation ratio of the random subset, against the package value
D_pkg <- eff_dim(sels[["random"]], ctx)
l_unc <- eigen(ctx[["f"]][sels[["random"]], sels[["random"]]],
               symmetric = TRUE, only.values = TRUE)$values
D_unc <- sum(l_unc)^2 / sum(l_unc^2)

# rank correlation with theta over random subsets, uncentered ratio and eff_dim()
set.seed(3)
rs_deff <- replicate(300, sample.int(ctx[["N"]], n_sel), simplify = FALSE)
th_rs  <- vapply(rs_deff, theta_group, numeric(1), ctx = ctx)
Dc_rs  <- vapply(rs_deff, eff_dim, numeric(1), ctx = ctx)
Du_rs  <- vapply(rs_deff, function(s) {
  l <- eigen(ctx[["f"]][s, s], symmetric = TRUE, only.values = TRUE)[["values"]]
  sum(l)^2 / sum(l^2)
}, numeric(1))
rho_unc <- cor(th_rs, Du_rs, method = "spearman")
rho_cen <- cor(th_rs, Dc_rs, method = "spearman")
stopifnot(abs(rho_unc) > abs(rho_cen), abs(rho_unc) < 1)   # "largely", not "only"

#' 
#' The submatrix is **double-centered** before the eigendecomposition. On a raw
#' all-positive `f` the leading eigenvalue is at least $n\theta$, because the
#' Rayleigh quotient of $\mathbf{f}_S$ at $\mathbf{1}/\sqrt{n}$ is
#' $\mathbf{1}'\mathbf{f}_S\mathbf{1}/n = n\theta_S$, and for the five selections
#' here it exceeds $n\theta_S$ by at most
#' `r signif(100 * (max(lead_ratio) - 1), 2)` %. An uncentered
#' version of @eq-catalogue-deff would largely re-measure $\theta$ under a more expensive name:
#' over 300 random subsets of 60 hybrids (seed 3) its rank correlation with $\theta_S$ is
#' `r fmt(rho_unc, 2)`, against `r fmt(rho_cen, 2)` for the double-centered $D_{\text{eff}}$.
#' "Largely" and not "only": the rank correlation is not $-1$, and the Rayleigh bound
#' fixes the leading eigenvalue, not the ratio. It is a mistake
#' worth naming because it is easy to make and produces a plausible-looking number.
#' 
#' The two forms are easy to tell apart. On the random subset of this chapter the package's double-centered
#' $D_{\text{eff}}$ is `r fmt(D_pkg, 2)` and the uncentered ratio is
#' `r fmt(D_unc, 2)`, a factor of `r fmt(D_pkg / D_unc, 0)` apart. The `eff_dim` column of the cached redundancy analysis
#' (@sec-choosing, external data, described in @sec-richness) has mean `r fmt(mean(red[["eff_dim"]]), 2)` and
#' range `r fmt(min(red[["eff_dim"]]), 2)` to `r fmt(max(red[["eff_dim"]]), 2)`, which is
#' of the order of the uncentered ratio and not of the package value. That cache's
#' setting is not recorded (@sec-choosing reads its 12,000 alleles as $2m$ with $m = 6{,}000$
#' markers, an inference) and this chapter runs at 2000 markers, so the comparison crosses
#' scales, and without a producer script it cannot be confirmed which form the cache
#' used. That the cached column is uncentered is therefore a reading of the numbers, not a
#' verified fact, and settling it needs the producer script of that cache.
#' 
#' ## Decomposition by heterotic group
#' 
#' The diversity **between** the two heterotic pools and the diversity **within** each
#' are different resources. With inbred parents, the complete factorial and flat
#' dominance ($d_k \equiv 1$), the divergence term of expected heterosis is `GD_BS`
#' itself (@sec-heterosis); with $d_k$ varying across loci it is the $d$-weighted
#' version, which `GD_BS` does not fix, so divergence is worth having where it lands on
#' the dominance loci and worth nothing where it does not. The diversity within each
#' pool is the part of gene diversity that enters the genic variance among hybrids:
#' @sec-response-genic derives this for an additive trait, inbred parents and the complete
#' factorial (the genic variance contains the within-pool part and not the between-pool
#' part) and says that genic variance is not response. `run_cycles()` logs `theta_A`, `theta_B`, `GD_T` and `GD_BS` every cycle, and the cached
#' `cycles_*.csv` carry those columns, but @sec-cycles plots only the index, `GD` (which is $GD_T$) and `F_drift`, and
#' reads the within-pool diversity as $GD_{WS} = GD_T - GD_{BS}$ at cycles 0 and 15 (tabulated) and
#' checks `theta_A` and `theta_B` against it in every row (an identity, not a result), so this
#' chapter does not demonstrate that within-pool diversity delivers response. The simulated
#' index of this chapter has no dominance term, so `GD_BS` below is a component of a
#' partition and not a heterosis measure. Following @caballero2002, compute molecular coancestry between lines
#' and weight it by each line's usage among the selected hybrids:
#' 
#' $$\theta_A = \mathbf{w}_A' \mathbf{f}^{L} \mathbf{w}_A, \qquad
#'   \theta_B = \mathbf{w}_B' \mathbf{f}^{L} \mathbf{w}_B, \qquad
#'   \theta_{AB} = \mathbf{w}_A' \mathbf{f}^{L} \mathbf{w}_B,$$ {#eq-catalogue-theta-pools}
#' 
#' with $\mathbf{w}_A$ and $\mathbf{w}_B$ the usage weights of the pool-A and pool-B
#' lines, each rescaled to sum to 1 within its pool (`line_weights()`, @sec-notation). @sec-choosing writes the usage weights over
#' both pools, $w_a = k_a/(2n)$ with $k_a$ the number of parental slots of line $a$, so that each pool sums to
#' $\tfrac12$; its block for pool A is $\tfrac12\mathbf{w}_A$ of this equation.
#' 
#' @tbl-catalogue-theta-pools gives the three for the five selections.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-theta-pools
#| tbl-cap: "Group coancestry within pool A ($\\theta_A$), within pool B ($\\theta_B$) and between the pools ($\\theta_{AB}$), @eq-catalogue-theta-pools, from `theta_pools()` on the line coancestry $\\mathbf{f}^L$ weighted by each line's usage among the selected hybrids. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. Dimensionless, four decimals."
fmt(t(sapply(sels, theta_pools, ctx = ctx)), 4)

#' 
#' Feeding those into the partition of @caballero2002 (@sec-subdivided) gives
#' @tbl-catalogue-gd-partition:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-gd-partition
#| tbl-cap: "Partition of gene diversity over the two heterotic pools (@sec-subdivided), from `gd_partition()`, pools weighted by the line usage of each selection: $GD_T = GD_{WI} + GD_{BI} + GD_{BS}$, $F_{ST} = GD_{BS}/GD_T$; `GD_WI_hyb`, half the mean heterozygosity of the selected hybrids. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. The chunk asserts $|GD_{WI}| < 10^{-12}$. Dimensionless, four decimals."
gdp <- t(sapply(sels, gd_partition, ctx = ctx))
stopifnot(all(abs(gdp[, "GD_WI"]) < 1e-12))
fmt(gdp, 4)

#' 
#' Two things to read in @tbl-catalogue-gd-partition. `GD_WI` is zero to machine precision (largest absolute
#' value across the five selections
#' `r fmt_sci(max(abs(gdp[, "GD_WI"])))`, asserted below $10^{-12}$):
#' the parent lines are
#' inbred, so there is no within-individual diversity at line level -- the algebra
#' of @sec-subdivided predicted this, and it is why `GD_WI_hyb`, the heterozygosity
#' actually carried inside the F1s, is reported separately. And `GD_BS` *rises*
#' under truncation, from
#' `r fmt(gd_partition(sels[["random"]], ctx)[["GD_BS"]], 4)` for the random set of this
#' chapter (one subset) to
#' `r fmt(gd_partition(sels[["truncation"]], ctx)[["GD_BS"]], 4)`. The rise below is
#' measured from the mean over 300 random subsets, which estimates the random
#' expectation better than that one subset does.
#' 
#' @tbl-catalogue-gdbs-conc compares three sources. The rise is measured, and the index of this simulation is additive in the two
#' parents (the chunk below asserts that a regression of the index on the parent lines
#' has $R^2 = 1$, @sec-simulating-crosses), with no dominance term, so no pair of lines
#' is complementary beyond the sum of its parents' values and complementarity between
#' lines cannot be the cause. @sec-era-step6 gives the algebra for the same effect on
#' the same kind of selection: with $\tilde f = (\theta_A + \theta_B)/2$ and
#' $\bar f = (\theta_A + 2\theta_{AB} + \theta_B)/4$,
#' $GD_{BS} = \tilde f - \bar f$ (@caballero2002), and concentrating usage inside one
#' pool raises $\tilde f$ about twice as fast as $\bar f$ at fixed $\mathbf{f}^L$ and fixed
#' $\theta_{AB}$ (exactly so only at fixed $\theta_{AB}$, which also moves with the usage
#' weights, as @sec-era-step6 states), so $GD_{BS}$ rises without any change in the lines. Truncation's effective number of
#' lines (`ne_lines_pool()`) is
#' `r fmt(ne_lines_pool(sels[["truncation"]], ctx)[["Ne_lines_A"]], 1)` in pool A and
#' `r fmt(ne_lines_pool(sels[["truncation"]], ctx)[["Ne_lines_B"]], 1)` in pool B,
#' against `r fmt(ne_lines_pool(sels[["random"]], ctx)[["Ne_lines_A"]], 1)` and
#' `r fmt(ne_lines_pool(sels[["random"]], ctx)[["Ne_lines_B"]], 1)` for the random set.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-gdbs-conc
#| tbl-cap: "Mean $GD_{BS}$ (`gd_partition()`) of subsets of $n$ = 60 hybrids over 300 draws (seed 5), for three sources: random, a random subset of the 625 hybrids; concentration, 60 hybrids drawn at random from the A $\\times$ B crosses of $k_A$ random pool-A lines and $k_B$ random pool-B lines, with no selection on the index and $k_A$, $k_B$ the effective numbers of lines of the truncation selection (`ne_lines_pool()`) rounded up (values in the text); truncation, the top 60 on the index, a single selection and so with no s.e.; s_e: s.d. over the 300 draws divided by $\\sqrt{300}$. Teaching scale (25 + 25 lines, 2000 markers, simulation seed 1). Dimensionless, five decimals."
# the index is additive in the two parents: no pair-specific term
fit_add <- lm(ctx[["index"]] ~ factor(ctx[["ped"]]$a) + factor(ctx[["ped"]]$b))
stopifnot(summary(fit_add)$r.squared > 1 - 1e-10)

# concentration alone: n_sel hybrids from the complete factorial of kA random lines
# of pool A and kB of pool B, with kA, kB the effective numbers of lines of the
# truncation selection rounded up (equal usage, so slightly LESS concentrated than
# truncation); no selection on the index
ne_tr <- ne_lines_pool(sels[["truncation"]], ctx)
kA <- ceiling(ne_tr[["Ne_lines_A"]]); kB <- ceiling(ne_tr[["Ne_lines_B"]])
stopifnot(kA * kB >= n_sel)
lines_A <- sort(unique(ctx[["ped"]]$a)); lines_B <- sort(unique(ctx[["ped"]]$b))
gdbs <- function(s) gd_partition(s, ctx)[["GD_BS"]]
R_conc <- 300
set.seed(5)
gdbs_random <- replicate(R_conc, gdbs(sample.int(ctx[["N"]], n_sel)))
set.seed(5)
gdbs_conc <- replicate(R_conc, {
  cand <- which(ctx[["ped"]]$a %in% sample(lines_A, kA) &
                ctx[["ped"]]$b %in% sample(lines_B, kB))
  gdbs(cand[sample.int(length(cand), n_sel)])
})
gdbs_trunc <- gdbs(sels[["truncation"]])
conc_share <- (mean(gdbs_conc) - mean(gdbs_random)) / (gdbs_trunc - mean(gdbs_random))
fmt(data.frame(GD_BS = c(random = mean(gdbs_random), concentration = mean(gdbs_conc),
                         truncation = gdbs_trunc),
               s_e = c(sd(gdbs_random), sd(gdbs_conc), NA) / sqrt(R_conc)), 5)

#' 
#' The share depends on how many lines the equal-usage arm uses, so it was recomputed
#' under two other matching rules (chunk `gdbs-matching`, same seed and 300 draws):
#' the numbers of distinct lines in the truncation selection, and a rule roughly midway
#' between the two (the integer part of the mean of the two pairs of counts). None of
#' the three arms reproduces the usage profile of truncation: equal usage over $k_A \times k_B$
#' lines is less concentrated than the unequal usage of truncation. The control that does
#' keep that profile is the one of @sec-era-step6, whose twenty-draw version is
#' @tbl-era-step6-seeds: permute the usage counts of the truncation selection among the lines
#' of each pool, so that the number of lines used and how unevenly are those of truncation
#' and only *which* lines is discarded (chunk `gdbs-permutation`, 2000 permutations, seed 41).
#' @tbl-catalogue-gdbs-shares gives the four shares.
#' 
## -----------------------------------------------------------------------------
#| label: gdbs-matching
#| output: false
# same draw as above for each rule; only (kA, kB) changes
dist_AB <- c(length(unique(ctx[["ped"]]$a[sels[["truncation"]]])),
             length(unique(ctx[["ped"]]$b[sels[["truncation"]]])))
mid_AB  <- floor((c(kA, kB) + dist_AB) / 2)
R_gdbs <- mean(gdbs_random); se_R <- sd(gdbs_random) / sqrt(R_conc)
den_gdbs <- gdbs_trunc - R_gdbs
# share of the rise (truncation minus random mean) reproduced by a control of mean g_bar
# and Monte Carlo s.e. se_g; delta method on (g - R)/(T - R) with g and R independent;
# T is one selection and carries no s.e.
share_se <- function(g_bar, se_g)
  c(mean = g_bar, share = (g_bar - R_gdbs) / den_gdbs,
    se = sqrt((se_g / den_gdbs)^2 + (se_R * (g_bar - gdbs_trunc) / den_gdbs^2)^2))
share_k <- function(k) {
  stopifnot(prod(k) >= n_sel)
  set.seed(5)
  g <- replicate(R_conc, {
    cand <- which(ctx[["ped"]]$a %in% sample(lines_A, k[1]) &
                  ctx[["ped"]]$b %in% sample(lines_B, k[2]))
    gdbs(cand[sample.int(length(cand), n_sel)])
  })
  share_se(mean(g), sd(g) / sqrt(R_conc))
}
sh_ceil <- share_k(c(kA, kB)); sh_mid <- share_k(mid_AB); sh_dist <- share_k(dist_AB)
stopifnot(isTRUE(all.equal(unname(sh_ceil[["share"]]), conc_share)))  # same rule, same number

#' 
## -----------------------------------------------------------------------------
#| label: gdbs-permutation
#| output: false
# permutation of the usage counts of truncation among the lines of each pool
# (the control of @sec-era-step6); GD_BS from the usage weights and fL
w_tr <- line_weights(sels[["truncation"]], ctx)
iA <- which(ctx[["pool"]] == "A"); iB <- which(ctx[["pool"]] == "B")
gbs_w <- function(wA, wB) {      # GD_BS = (theta_A + theta_B)/4 - theta_AB/2
  fL <- ctx[["fL"]]
  (drop(wA %*% fL %*% wA) + drop(wB %*% fL %*% wB)) / 4 - drop(wA %*% fL %*% wB) / 2
}
stopifnot(isTRUE(all.equal(gbs_w(w_tr$A, w_tr$B), gdbs_trunc)))
n_perm <- 2000
set.seed(41)
perm_gdbs <- replicate(n_perm, {
  wA <- w_tr$A; wA[iA] <- w_tr$A[sample(iA)]
  wB <- w_tr$B; wB[iB] <- w_tr$B[sample(iB)]
  gbs_w(wA, wB)
})
sh_perm <- share_se(mean(perm_gdbs), sd(perm_gdbs) / sqrt(n_perm))
z_perm  <- (gdbs_trunc - mean(perm_gdbs)) / sd(perm_gdbs)
p_perm  <- (1 + sum(abs(perm_gdbs - mean(perm_gdbs)) >= abs(gdbs_trunc - mean(perm_gdbs)))) /
  (1 + n_perm)
# the sentences below read: usage profile alone reproduces most of the rise, and truncation
# is within 2 permutation s.d. of the permutation mean on this draw
stopifnot(sh_perm[["share"]] > 0.5, abs(z_perm) < 2,
          sh_perm[["share"]] > sh_ceil[["share"]])

#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-gdbs-shares
#| tbl-cap: "Share of the rise in $GD_{BS}$, from the mean of 300 random subsets of $n$ = 60 (seed 5, the random row of @tbl-catalogue-gdbs-conc) to the truncation selection, reproduced by each control. GD_BS: mean of the control; share_percent: $100\\,(\\text{control} - \\text{random mean})/(\\text{truncation} - \\text{random mean})$; se_percent: its Monte Carlo standard error by the delta method, with the control mean and the random mean independent, from the draws only (the truncation selection is one selection and carries none, and neither does the founder draw). equal usage, three rules: $k_A \\times k_B$ lines drawn at random, $k_A$, $k_B$ the effective numbers of lines of truncation rounded up (ceiling), the integer part of the mean of the ceiling and the distinct counts (mid), the distinct counts (distinct), 300 draws each; permutation: 2000 permutations of the truncation usage counts among the lines of each pool (seed 41). Teaching scale (25 + 25 lines, 2000 markers, simulation seed 1). GD_BS dimensionless, five decimals; percentages, one decimal."
sh_tab <- rbind(`equal usage, ceiling` = sh_ceil, `equal usage, mid` = sh_mid,
                `equal usage, distinct` = sh_dist, permutation = sh_perm)
data.frame(k_A_x_k_B = c(paste(kA, kB, sep = " x "), paste(mid_AB, collapse = " x "),
                         paste(dist_AB, collapse = " x "), "usage of truncation"),
           GD_BS = fmt(sh_tab[, "mean"], 5),
           share_percent = fmt(100 * sh_tab[, "share"], 1),
           se_percent = fmt(100 * sh_tab[, "se"], 1))

#' 
#' Result. The mean `GD_BS` of `r R_conc` random subsets of 60 hybrids is
#' `r fmt(R_gdbs, 4)` (s.e. `r fmt_sci(se_R)`); the truncation selection has
#' `r fmt(gdbs_trunc, 4)`. Subsets of 60 hybrids drawn from
#' `r kA` random pool-A lines crossed with `r kB` random pool-B lines, with no
#' selection on the index, have `r fmt(mean(gdbs_conc), 4)` (s.e.
#' `r fmt_sci(sd(gdbs_conc) / sqrt(R_conc))`): line concentration alone with equal usage
#' reproduces `r fmt(100 * sh_ceil[["share"]], 0)` % (s.e. `r fmt(100 * sh_ceil[["se"]], 1)` %)
#' of the rise from the random mean to truncation under the rule $k_A \times k_B$ =
#' `r kA` $\times$ `r kB`; with `r mid_AB[1]` $\times$ `r mid_AB[2]` lines the share is
#' `r fmt(100 * sh_mid[["share"]], 0)` % (s.e. `r fmt(100 * sh_mid[["se"]], 1)` %), and with
#' the `r dist_AB[1]` $\times$ `r dist_AB[2]` distinct lines of the truncation selection it is
#' `r fmt(100 * sh_dist[["share"]], 0)` % (s.e. `r fmt(100 * sh_dist[["se"]], 1)` %). The
#' 2000 permutations of the usage counts of truncation have mean `GD_BS`
#' `r fmt(mean(perm_gdbs), 4)` and s.d. `r fmt(sd(perm_gdbs), 5)`, which reproduces
#' `r fmt(100 * sh_perm[["share"]], 0)` % (s.e. `r fmt(100 * sh_perm[["se"]], 1)` %) of the
#' rise; the truncation selection lies `r fmt(z_perm, 1)` permutation s.d. above the
#' permutation mean (two-sided permutation $p$ = `r fmt(p_perm, 2)`).
#' 
#' Interpretation. The share from the equal-usage arm is not a property of the selection
#' alone: it falls as the arm uses more lines, because equal usage over the distinct lines of
#' the truncation selection is far less concentrated than the truncation's own usage
#' (effective numbers of lines `r fmt(ne_tr[["Ne_lines_A"]], 1)` and
#' `r fmt(ne_tr[["Ne_lines_B"]], 1)`). Those arms therefore measure the effect of a less
#' concentrated usage than truncation's, and the three shares are read as the sensitivity of
#' the share to the number of lines used, not as the control. The permutation keeps
#' the usage profile of truncation, and on this draw it reproduces
#' `r fmt(100 * sh_perm[["share"]], 0)` % of the rise; the remaining
#' `r fmt(100 * (1 - sh_perm[["share"]]), 0)` % is not distinguishable from permutation noise
#' on this draw ($z$ = `r fmt(z_perm, 1)`), which does not show that which lines are used
#' contributes nothing. This agrees with @tbl-era-step6-seeds, where the same permutation over
#' twenty founder draws gives for truncation "mostly the concentration of usage, with a
#' smaller contribution of which lines are concentrated on" that those twenty draws do not
#' size (@sec-era-step6). The rise therefore needs no heterosis reading (the index is additive in
#' the parents, asserted above) and is mostly the usage-concentration effect of the algebra of
#' @sec-era-step6. What limits it: what is not isolated is the remainder, which could be
#' selection on the index favouring lines that are also more divergent; this is one founder
#' draw, one subset size and one selector, the permutation keeps the usage counts of
#' truncation, which is not a model of how a programme would concentrate usage, and the
#' comparison was not run at another scale.
#' 
#' ::: {.callout-note}
#' ## Global $\theta$ does not say which pool was eroded
#' 
#' $\theta_S$ and $GD$ pool both heterotic groups into one number. Under truncation
#' the global loss is visible (the $z$ of `GD` in @tbl-catalogue-z), but only
#' the per-pool quantities show that it falls mostly on one pool. Whether a plan
#' exists that erodes one pool at an acceptable global $\alpha$ is not tested in
#' this chapter. `ne_lines_pool()` is the cheap version of the per-pool
#' diagnostic -- it needs no `fL`, only the pedigree. Its output for the five
#' selections is @tbl-catalogue-ne-lines.
#' :::
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-ne-lines
#| tbl-cap: "Effective number of lines per pool, from `ne_lines_pool()`: $1/\\sum_i p_i^2$ as in @eq-catalogue-ne-par, with $p_i$ the frequency of line $i$ among the pool-A parents (Ne_lines_A) or the pool-B parents (Ne_lines_B) of the selected hybrids; at most 25 per pool. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. Number of lines, two decimals."
fmt(t(sapply(sels, ne_lines_pool, ctx = ctx)), 2)

#' 
#' ### Where this could go next
#' 
#' $\theta_A$, $\theta_B$ and $\theta_{AB}$ as computed here are **diagnostic**:
#' reported, not fed back into the objective. The subdivided-population literature
#' offers a ready-made way to promote them into a tunable target. Total gene
#' diversity partitions as $H_T = H_S + D_G$ [@nei1973] ($D_G$ is the symbol of
#' @lopezcortegano2019 for the between-subpopulation component, which they take from
#' Nei; Nei's own symbol was not checked, only his abstract was read), and
#' @caballerorodriguezramilo2010 give the allelic analogue $A_T = A_S + D_A$.
#' @lopezcortegano2019, managing a simulated population subdivided into five
#' subpopulations, maximise the weighted forms
#' 
#' $$H_\lambda = D_G + \lambda H_S, \qquad A_\lambda = D_A + \lambda A_S,$$ {#eq-catalogue-lambda}
#' 
#' where $H_S$ and $A_S$ are the within-subpopulation components, $D_G$ and $D_A$
#' the between-subpopulation components, and $\lambda \in [0, \infty)$ is a weight
#' chosen by the manager. The subscript $\lambda$ marks this as the **weighted
#' objective**, distinct from Nei's unweighted total $H_T = H_S + D_G$: the two are equal only at $\lambda = 1$. Reading the two subpopulations
#' as the two heterotic pools is this book's analogy, not theirs. $\lambda = 0$ optimises only between-pool divergence -- protects
#' the divergence term of heterosis, ignores each pool's internal health. $\lambda \to \infty$ optimises
#' only within-pool diversity -- protects each pool's future options, ignores the
#' cross.
#' 
#' That maps directly onto the two constraints a maize breeder already has in mind
#' but applies only qualitatively: *don't blend the pools* versus *don't paint
#' either pool into a corner*. Turning $\lambda$ into a second explicit knob
#' alongside $\alpha_{\max}$ is the natural next step if pool erosion shows up in
#' practice. The current implementation reports the ingredients and leaves the
#' weighting to the analyst.
#' 
#' $\lambda$ need not stay a matter of taste when the objective is expected
#' heterosis. Take inbred parents, two pools with equal weight, which the A $\times$ B
#' complete factorial imposes, and per locus $H_{S,k} = p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$,
#' $H_{T,k} = 2\bar p_k(1 - \bar p_k)$ and $D_{G,k} = H_{T,k} - H_{S,k} = y_k^2/2$,
#' with $\bar p_k$ and $y_k$ as in @eq-het-split. Averaged over loci,
#' $H_S = m^{-1}\sum_k H_{S,k}$ and $D_G = m^{-1}\sum_k D_{G,k}$, as in the partition of
#' @sec-subdivided. By @eq-het-split the expected heterozygosity of the A $\times$ B
#' crosses at locus $k$ is $H_{T,k} + D_{G,k}$, and since $H_{T,k} = H_{S,k} + D_{G,k}$
#' it is also
#' 
#' $$p_{Ak} + p_{Bk} - 2p_{Ak}p_{Bk} = H_{T,k} + D_{G,k} = H_{S,k} + 2D_{G,k}.$$ {#eq-catalogue-het-hs-dg}
#' 
#' The shared term of @eq-het-split is $H_{T,k}$, not $H_{S,k}$: it already contains
#' one $D_{G,k}$. With $d_k \equiv 1$ the expected heterosis, averaged over loci, is
#' $H_S + 2D_G = 2(D_G + H_S/2)$, twice $H_\lambda$ of @eq-catalogue-lambda with
#' $\lambda = 1/2$ fixed by the algebra. With dominance effects $d_k$ (@sec-heterosis),
#' $m^{-1}\sum_k d_k(H_{S,k} + 2D_{G,k}) = 2\bar d_D\,(D_G + \lambda_d H_S)$, where
#' 
#' $$\lambda_d = \frac{\bar d_H}{2\,\bar d_D}, \qquad
#'   \bar d_H = \frac{\sum_k d_k H_{S,k}}{\sum_k H_{S,k}}, \qquad
#'   \bar d_D = \frac{\sum_k d_k D_{G,k}}{\sum_k D_{G,k}}$$ {#eq-catalogue-lambda-d}
#' 
#' are the $H_S$-weighted and $D_G$-weighted means of $d$. Reading $\lambda_d$ as a
#' maximisation weight, $\lambda_d \in [0, \infty)$, needs net directional dominance
#' on the two weighted loci, $\bar d_D > 0$ and $\bar d_H \ge 0$: if $\bar d_D \le 0$
#' the leading factor $2\bar d_D$ reverses the objective (maximising expected
#' heterosis would then minimise the bracket, or leave $\lambda_d$ undefined at
#' $\bar d_D = 0$), and $\bar d_H \ge 0$ is what keeps $\lambda_d$ non-negative.
#' $\lambda_d$ departs from $1/2$ only when dominance lines up differently with
#' within-pool heterozygosity than with between-pool divergence, and a
#' frequency-only partition cannot see that because $d$ does not appear in it. $\lambda_d$ is computed from a plan's own
#' frequencies, so it is a local weight rather than a constant of the population,
#' and it is the right weight only for expected heterosis as the objective:
#' @lopezcortegano2019 run $\lambda = 1$ mainly and also $\lambda = 0$, $0.5$ and
#' $1000$ (p. 3); they take $0.5$ from Bennewitz and Meuwissen (2006), as a value
#' suggested to maximise the total genetic variance of a hypothetical quantitative
#' trait (as reported there, p. 3). That reference is second-hand here: the paper was
#' not read, and a Crossref search for it returned no verifiable record (the reference
#' list of @lopezcortegano2019 gives a title beginning "Breed conservation priorities" in
#' a volume edited by K. Oldenbroek), so it has no entry in the bibliography. The weight $1/2$ is also the
#' $\lambda_d$ of flat dominance, in the same form $D_G + \lambda H_S$, but the two
#' arguments differ (the variance of a quantitative trait there, the expected
#' heterozygosity of the F1 here) and whether they are related is not examined.
#' In the partition of @sec-subdivided, $H_T = GD_T$, $D_G = GD_{BS}$ and
#' $H_S = GD_T - GD_{BS} = GD_{WI} + GD_{BI} = GD_{WS}$; @eq-catalogue-het-hs-dg is then
#' $1 - \theta_{AB} = GD_T + GD_{BS}$, @eq-het-theta-ab, which @sec-heterosis checks on
#' the full factorial and which the chunk below asserts on the five selections
#' (@tbl-catalogue-het-identity), together with the per-locus algebra on random
#' frequencies. $1 - \theta_{AB}$ is the expected heterozygosity of the complete factorial of
#' the selected lines at their usage weights. It is not the heterozygosity of the pairs
#' actually kept, $2\,GD_{WI\text{-}hyb}$ (the `F1_het` of @tbl-era-hom-two-levels-het),
#' which the table gives in its last column.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-het-identity
#| tbl-cap: "@eq-catalogue-het-hs-dg at the level of the lines: one_minus_theta_AB, $1 - \\theta_{AB}$ from `theta_pools()`, the expected heterozygosity of the complete factorial of the selected lines at their usage weights; HS_plus_2DG, $H_S + 2D_G = (GD_T - GD_{BS}) + 2\\,GD_{BS}$ from `gd_partition()`; F1_realised, $2\\,GD_{WI\\text{-}hyb}$ from `gd_partition()`, the heterozygosity of the 60 pairs actually kept (not asserted equal to the other two). Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. The chunk asserts the first two columns equal with `all.equal()`, and the per-locus form of @eq-catalogue-het-hs-dg on 10000 random pairs of pool frequencies (seed 3). Dimensionless, six decimals."

het_check <- t(sapply(sels, function(s) {
  tp <- theta_pools(s, ctx); gp <- gd_partition(s, ctx)
  c(one_minus_theta_AB = 1 - tp[["theta_AB"]],
    HS_plus_2DG = (gp[["GD_T"]] - gp[["GD_BS"]]) + 2 * gp[["GD_BS"]],
    F1_realised = 2 * gp[["GD_WI_hyb"]])
}))
stopifnot(isTRUE(all.equal(het_check[, "one_minus_theta_AB"], het_check[, "HS_plus_2DG"])))

# the per-locus algebra of @eq-catalogue-het-hs-dg, on random pool frequencies
set.seed(3)
pA <- runif(1e4); pB <- runif(1e4)
HS <- pA * (1 - pA) + pB * (1 - pB)
DG <- (pA - pB)^2 / 2
HT <- 2 * ((pA + pB) / 2) * (1 - (pA + pB) / 2)
stopifnot(isTRUE(all.equal(HT, HS + DG)),
          isTRUE(all.equal(pA + pB - 2 * pA * pB, HT + DG)),
          isTRUE(all.equal(pA + pB - 2 * pA * pB, HS + 2 * DG)))
fmt(het_check, 6)

#' 
#' The first two columns agree by construction of the partition, so they check
#' @eq-het-theta-ab on these selections and not an independent measurement. The pairs
#' actually kept differ from the factorial of their lines by up to
#' `r fmt(max(abs(het_check[, "one_minus_theta_AB"] - het_check[, "F1_realised"])), 4)`
#' in heterozygosity across the five selections.
#' 
#' @eq-catalogue-lambda-d is an identity, not a definition, so the chunk below asserts
#' it (@tbl-catalogue-lambda-d). The pool frequencies are those of the selected lines at their usage weights
#' (`line_weights()`, `simulate_lines()`), and the dominance effects $d_k$ are drawn
#' from a gamma law, so they vary across loci; with $d_k \equiv 1$,
#' $\lambda_d = 1/2$ exactly. The identity also equals the closed form
#' `heterosis_expected()` divided by $m$.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-lambda-d
#| tbl-cap: "$\\lambda_d$ (@eq-catalogue-lambda-d) and the check of the identity behind it, for the five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1; selections as in @tbl-catalogue-offdiag), with pool frequencies from the line usage of each selection (`line_weights()`). lambda_d_flat: flat dominance, $d_k \\equiv 1$; lambda_d_gamma: $d_k$ drawn from a gamma law (shape 2, rate 4, seed 8); relative_error: $|\\mathrm{lhs} - \\mathrm{rhs}|/\\mathrm{lhs}$ of the identity stated with @eq-catalogue-lambda-d, with gamma $d_k$, rounded to four decimals and so printed as 0 (its size is given in the text). The chunk asserts the identity to a relative tolerance of $10^{-12}$ and its equality with `heterosis_expected()`/$m$. Dimensionless."
Lh <- simulate_lines(book_cfg) / 2           # lines, 0/1; same draw as ctx
lambda_d_check <- function(s, d) {
  w <- line_weights(s, ctx)
  pA_ <- drop(w$A %*% Lh); pB_ <- drop(w$B %*% Lh)
  HS_ <- pA_ * (1 - pA_) + pB_ * (1 - pB_); DG_ <- (pA_ - pB_)^2 / 2
  dH <- sum(d * HS_) / sum(HS_); dD <- sum(d * DG_) / sum(DG_)
  lam <- dH / (2 * dD)
  lhs <- mean(d * (HS_ + 2 * DG_))
  rhs <- 2 * dD * (mean(DG_) + lam * mean(HS_))
  stopifnot(dD > 0, dH >= 0,                 # the conditions stated above
            isTRUE(all.equal(lhs, rhs, tolerance = 1e-12)),
            isTRUE(all.equal(lhs, heterosis_expected(pA_, pB_, d) / length(d),
                             tolerance = 1e-12)))
  c(lambda_d = lam, relative_error = abs(lhs - rhs) / lhs)
}
set.seed(8)
d_k <- stats::rgamma(ctx[["m"]], shape = 2, rate = 4)
lam_flat <- t(sapply(sels, lambda_d_check, d = rep(1, ctx[["m"]])))
stopifnot(all(abs(lam_flat[, "lambda_d"] - 1/2) < 1e-12))
lam_var <- t(sapply(sels, lambda_d_check, d = d_k))
fmt(cbind(lambda_d_flat = lam_flat[, "lambda_d"], lambda_d_gamma = lam_var[, "lambda_d"],
          relative_error = lam_var[, "relative_error"]), 4)

#' 
#' With flat $d$ the five selections give $\lambda_d = 1/2$ (asserted to 1e-12); with
#' the gamma $d_k$ (seed 8) $\lambda_d$ ranges from `r fmt(min(lam_var[, "lambda_d"]), 3)` to
#' `r fmt(max(lam_var[, "lambda_d"]), 3)`, and the identity holds to a relative error of at
#' most `r fmt_sci(max(lam_var[, "relative_error"]))` (one draw of $d_k$).
#' 
#' ## The correct baseline {#sec-baseline}
#' 
#' ### Why not compare against the whole candidate set
#' 
#' The natural comparison -- coancestry of the selected set against that of the
#' whole candidate set -- is **biased by construction**. Applying @eq-catalogue-split
#' to both:
#' 
#' $$\mathbb{E}[\theta_S] - \theta_N
#'   = \left(\frac{1}{n} - \frac{1}{N}\right)\left(\bar f_d - \bar f_o\right) > 0,$$ {#eq-catalogue-bias}
#' 
#' where $\theta_N$ is @eq-catalogue-theta with $S$ the whole candidate set of $N$
#' candidates, the expectation is over random subsets $S$ of size $n$ drawn without
#' replacement, and $\bar f_d$, $\bar f_o$ are the candidate set's diagonal and
#' off-diagonal means; the inequality holds since $\bar f_d > \bar f_o$ whenever
#' individuals are not clones. For a given, non-random $S$ the means of @eq-catalogue-split are
#' the set's own and the difference can take either sign: the max-diversity greedy
#' of this chapter has $\theta_S =$
#' `r fmt(theta_group(sels[["greedy_div"]], ctx), 5)` against
#' $\theta_N =$ `r fmt(theta_group(seq_len(ctx[["N"]]), ctx), 5)`. A **random**
#' sample already looks less diverse than the candidate set it came from, with no
#' selection whatsoever. The bias is pure sampling and grows as the sample shrinks. @tbl-catalogue-bias
#' compares the prediction with the mean of 400 random subsets.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-bias
#| tbl-cap: "The bias of @eq-catalogue-bias for $n$ = 60 of the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1). predicted: $(1/n - 1/N)(\\bar f_d - \\bar f_o)$; observed: mean $\\theta_S$ over 400 random subsets (`set.seed(11)`) minus $\\theta_N$; mc_se: s.d. of the 400 values divided by $\\sqrt{400}$. The chunk asserts $|\\text{observed} - \\text{predicted}| < 4$ mc_se. Dimensionless, four significant digits."
fd <- mean(diag(ctx[["f"]])); fo <- mean(ctx[["f"]][upper.tri(ctx[["f"]])])
predicted_bias <- (1 / n_sel - 1 / ctx[["N"]]) * (fd - fo)

set.seed(11)
th <- replicate(400, theta_group(sample.int(ctx[["N"]], n_sel), ctx))
observed_bias <- mean(th) - theta_group(seq_len(ctx[["N"]]), ctx)
mc_se <- sd(th) / sqrt(length(th))
stopifnot(abs(observed_bias - predicted_bias) < 4 * mc_se)

data.frame(quantity = c("predicted", "observed", "mc_se"),
           value = formatC(c(predicted_bias, observed_bias, mc_se),
                           digits = 4, format = "g"))

#' 
#' @eq-catalogue-bias is exact in expectation. The observed residual is
#' `r fmt((observed_bias - predicted_bias) / mc_se, 2)` Monte Carlo standard errors
#' of the mean over 400 subsets, and the chunk asserts that it stays within 4.
#' 
#' Note also that the **off-diagonal** mean of a random subset *is* an unbiased
#' estimator of the candidate set's off-diagonal mean. So the metric many programmes
#' already use is free of this particular bias -- but it is not $\theta_S$. By
#' @eq-catalogue-split it omits the term $\bar f_d/n$, the part of the set's coancestry that
#' depends on $n$ and is real when the set is used as a crossing pool, so
#' $1/(2\bar f_o)$ is not the $N_s$ of the set and the gap between the two grows as
#' $n$ shrinks.
#' 
#' ### Operational definition of loss
#' 
#' The "0 % loss" reference is the **distribution of random subsets of the same
#' size**:
#' 
#' $$\alpha = \frac{GD_{\text{ref}} - GD_S}{GD_{\text{ref}}}.$$ {#eq-catalogue-alpha}
#' 
#' Here $GD_{\text{ref}}$ (`gd_ref` in the code) is the mean $GD$ of random subsets of
#' size $n$.
#' $\alpha = 0$ means "as diverse as a random sample of the same size";
#' $\alpha < 0$ means more diverse than chance. Resampling also delivers the
#' standard deviation, and hence a z-score for any strategy. @tbl-catalogue-gd-baseline
#' gives the baseline of this chapter's candidate set.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-gd-baseline
#| tbl-cap: "The baseline $GD_{\\text{ref}}$ of this chapter's candidate set, from `null_distribution()` with `B` = 2000 random subsets of $n$ = 60 (seed 7) of the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1). GD_candidates: $GD$ of all 625 hybrids; GD_ref: mean $GD$ of the subsets; sd: their s.d.; gap_se: sd divided by $\\sqrt{2000}$, the Monte Carlo standard error of GD_ref; apparent_loss_percent_if_wrong_baseline: $100(\\text{GD\\_candidates} - \\text{GD\\_ref})/\\text{GD\\_candidates}$, in percent. Dimensionless except the last row, in percent; five significant digits."
# B = 2000 cheap and B_full = 1000 full draws, seed 7 (stated, not the default): the null of @sec-genomic-era
null <- null_distribution(ctx, n_sel, B = 2000, B_full = 1000, seed = 7)
# the null and the caps stated in the captions of this chapter
stopifnot(book_cfg$seed == 1, book_cfg$n_pool_A == 25, book_cfg$n_pool_B == 25,
          nrow(null$cheap) == 2000, nrow(null$full) == 1000,
          max_line_use(sels[["trunc_cap"]], ctx) == 4)
gd_pop <- gene_diversity(seq_len(ctx[["N"]]), ctx)
gdb <- c(GD_candidates = gd_pop,
         GD_ref        = null$gd_ref,
         sd            = null$gd_sd,
         gap_se        = null$gd_sd / sqrt(nrow(null$cheap)),
         apparent_loss_percent_if_wrong_baseline = 100 * (gd_pop - null$gd_ref) / gd_pop)
data.frame(quantity = names(gdb), value = formatC(gdb, digits = 5, format = "g"),
           row.names = NULL)

#' 
#' The last row of @tbl-catalogue-gd-baseline is what a programme would report as a diversity loss, in percent, if it
#' compared against the full candidate set. It is entirely a sampling artefact, and it is the
#' quantity that @tbl-gd-baseline of @sec-simulating-crosses measures on its own subsets,
#' whose percentage differs from this one by the draw of the subsets. `gap_se` is the
#' Monte Carlo standard error of $GD_{\text{ref}}$, the s.d. of the subsets divided by the square
#' root of their number.
#' @tbl-catalogue-alpha gives $\alpha$ for the five selections against the
#' correct reference.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-alpha
#| tbl-cap: "Diversity loss $\\alpha$ (@eq-catalogue-alpha), from `alpha_loss()`, against $GD_{\\text{ref}}$ estimated by `null_distribution()` as the mean $GD$ of 2000 random subsets of $n$ = 60 (`B` = 2000, seed 7). Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. Negative values are more diverse than the random reference. Proportion, five decimals."
fmt(data.frame(alpha = sapply(sels, alpha_loss, ctx = ctx, gd_ref = null$gd_ref)), 5)

#' 
#' Negative values are selections *more* diverse than chance, which is exactly what
#' the max-diversity greedy is for.
#' 
#' ### How to set the $\alpha$ limit
#' 
#' The acceptable limit **should not be chosen a priori.** Pure truncation -- the
#' unconstrained optimum of the index -- gives the $\alpha$ (@eq-catalogue-alpha) at which the constraint
#' stops binding. This is not the largest $\alpha$ over all subsets, which a
#' minimum-diversity selection would reach; it is the largest $\alpha$ a
#' gain-maximising selection ever needs. If it is below your intended limit, the
#' constraint restricts nothing and you have bought a false sense of control.
#' 
## -----------------------------------------------------------------------------
#| label: attainable-alpha
#| output: false
# values used inline in the next paragraph
attainable <- alpha_loss(sel_truncation(ctx, n_sel), ctx, null$gd_ref)

#' 
## -----------------------------------------------------------------------------
#| label: alpha-draws
#| output: false
# the attainable alpha over founder draws; the unit of replication is the draw.
# Each draw has its own null (300 cheap subsets, seed 7); the capped truncation is kept
# for the constraint test at the end of the chapter.
alpha_draws <- t(vapply(1:40, function(sd_) {
  cx <- simulate_data(utils::modifyList(book_cfg, list(seed = sd_)))
  nl <- null_distribution(cx, n_sel, B = 300, B_full = 10, seed = 7)
  c(alpha_trunc = alpha_loss(sel_truncation(cx, n_sel), cx, nl[["gd_ref"]]),
    alpha_cap   = alpha_loss(sel_truncation_cap(cx, n_sel), cx, nl[["gd_ref"]]),
    cv_gd       = nl[["gd_sd"]] / nl[["gd_ref"]])
}, numeric(3)))
n_bind <- sum(alpha_draws[, "alpha_trunc"] >= 0.05)
# draw 1 is the draw of this chapter; its alpha here is against a 300-subset null, the
# alpha above against the 2000-subset null of the baseline table
stopifnot(nrow(alpha_draws) == 40, attainable < 0.05,
          abs(alpha_draws[1, "alpha_trunc"] - attainable) < 0.002)

#' 
#' At this book's teaching scale (25 + 25 lines, 2000 markers, $n =$ `r n_sel`)
#' truncation reaches $\alpha =$ `r fmt(100 * attainable, 2)` % on the founder draw of this
#' chapter (simulation seed 1), which is one draw. Over 40 founder draws (data seeds 1 to 40,
#' each against its own null of 300 random subsets, seed 7) the $\alpha$ of truncation
#' ranges from `r sprintf("%.2f", 100 * min(alpha_draws[, "alpha_trunc"]))` % to
#' `r sprintf("%.2f", 100 * max(alpha_draws[, "alpha_trunc"]))` % (median
#' `r sprintf("%.2f", 100 * median(alpha_draws[, "alpha_trunc"]))` %) and is at least 5 % on
#' `r n_bind` of the 40, so a 5 % limit would be inoperative on `r 40 - n_bind` of the draws
#' and bind on `r n_bind`: whether it restricts anything depends on the draw. The value at the
#' package's production scale (71 + 71 lines, 25000 markers, as in A8 of
#' @sec-era-programme) and at the `sim_config` default (50 + 50 lines, 5000 markers) is
#' not computed in this chapter, and these teaching-scale values do not transfer to either. The correct
#' procedure is to trace the $\alpha$-versus-gain frontier and set the budget on it
#' (@sec-ocs finds no sharp knee on its dataset, and leaves the point to the programme):
#' @sec-ocs shows the frontier of the greedy over the merit weight and
#' @sec-combinatorial gives the recipe.
#' 
#' ## Reading the metrics against the null {#sec-catalogue-null}
#' 
#' A metric without a baseline says nothing. The z-score of a metric against the
#' random-subset null is how this book reports a metric's distance from random sampling;
#' @tbl-catalogue-z gives it for eight of the metrics of this chapter: `GD`, `Ns`,
#' `Ne_parents`, `F_hom`, `F_drift`, `alleles_lost`, `ENE` and `ANE`. The other metrics of
#' this chapter are not read against the null here: the off-diagonal mean, $A_{\text{ret}}$,
#' $D_{\text{eff}}$, $\theta_A$, $\theta_B$, $\theta_{AB}$, $GD_{BS}$ and `GD_WI_hyb`. The
#' null of @sec-genomic-era is the same object and reads `cov_diag` and `rare_retained` (@tbl-era-signature-z) and
#' $GD_{BS}$, $F_{hom}$ and the realised F1 heterozygosity (@tbl-era-hom-two-levels-null)
#' against it. The absence of a metric from
#' @tbl-catalogue-z says only that this chapter does not report its $z$.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-z
#| tbl-cap: "z-score of eight metrics for each selection against the random-subset null of `null_distribution()`: (value $-$ mean over 1000 random subsets of the same size) / s.d. over those subsets, from `discriminatory_power()` with `null_distribution(ctx, 60, B = 2000, B_full = 1000, seed = 7)`, the null of @tbl-era-signature-z; the 1000 full draws depend on `B` because the cheap draws consume the random stream first. Five selections of $n$ = 60 from the $N$ = 625 hybrids of the teaching scale (25 + 25 lines, 2000 markers, simulation seed 1): random, a random subset (seed 42); trunc_cap, truncation on the index with each line used at most 4 times; greedy_w, greedy on index and coancestry with index weight $\\omega$ = 0.001 (argument `w` of `sel_greedy()`); greedy_div, greedy on coancestry alone ($\\omega$ = 0); truncation, the top 60 on the index. GD: gene diversity (@eq-hp-gd); Ns: status number (@eq-catalogue-ns); Ne_parents: @eq-catalogue-ne-par; F_hom, F_drift: the homozygosity and drift lenses of @sec-genomic-era; alleles_lost: @eq-catalogue-alleles-lost; ENE, ANE: @eq-catalogue-ene-ane. One decimal; the text gives the Monte Carlo error of the truncation z on GD and F_drift and the relative error that applies to each z. A z is a distance from random subsets in units of their own spread; it is not the size of a loss."
tab <- evaluate(sels, ctx, null$gd_ref)
zt <- discriminatory_power(tab, null)
# relative s.e. of a sample s.d. from B_full draws, normal approximation
rel_se_sd <- 1 / sqrt(2 * (nrow(null[["full"]]) - 1))
# coefficients of variation of the null, read in the text
cv_null <- sapply(c("theta", "Ne_parents"), function(v)
  sd(null[["full"]][, v]) / mean(null[["full"]][, v]))
stopifnot(cv_null[["theta"]] < cv_null[["Ne_parents"]],
          abs(zt["truncation", "GD"]) > abs(zt["truncation", "Ne_parents"]))
# change in theta of truncation against the two baselines used in the paragraph below:
# the chapter's own random subset (seed 42) and the mean of the full-draw null
th_trunc   <- theta_group(sels[["truncation"]], ctx)
chg_random <- th_trunc / theta_group(sels[["random"]], ctx) - 1
chg_null   <- th_trunc / mean(null[["full"]][, "theta"]) - 1
stopifnot(chg_random > 0, chg_null > 0,
          abs(chg_null / cv_null[["theta"]] - abs(zt["truncation", "GD"])) < 0.05)
fmt(as.data.frame(zt[
  , c("GD", "Ns", "Ne_parents", "F_hom", "F_drift", "alleles_lost", "ENE", "ANE")]), 1)

#' 
#' Read the rows against each other. Truncation is at $z =$
#' `r fmt(zt["truncation", "F_drift"], 1)` on `F_drift` against
#' `r fmt(zt["truncation", "GD"], 1)` on `GD`: the lens the constraint does not pin (@sec-genomic-era)
#' separates it from random subsets more strongly than the lens
#' it does, on this founder draw. The capped truncation shows another pattern: $z =$
#' `r fmt(zt["trunc_cap", "GD"], 1)` on `GD`, while `ANE` is at
#' `r fmt(zt["trunc_cap", "ANE"], 1)` and `alleles_lost` at
#' `r fmt(zt["trunc_cap", "alleles_lost"], 1)`.
#' 
#' A $z$ compares a selection with random subsets of the same size in units of their own
#' spread, so it is large wherever that spread is small. Over the
#' `r nrow(null[["full"]])` full draws of the null the coefficient of variation is
#' `r fmt(cv_null[["theta"]], 4)` for $\theta$ and `r fmt(cv_null[["Ne_parents"]], 3)` for
#' $N_{e,\text{par}}$, which is why, on this draw, truncation's change in $\theta$ is large in null s.d. of `GD`.
#' Two baselines are involved and they are not the same number. Against the chapter's single random subset (seed 42, as in @sec-catalogue-neparents) truncation's change in $\theta$ is +`r fmt(100 * chg_random, 2)` %. Against the mean of the `r nrow(null[["full"]])` full null draws it is +`r fmt(100 * chg_null, 2)` %, and that relative change is `r fmt(chg_null / cv_null[["theta"]], 1)` times the null coefficient of variation of $\theta$, which is the $|z|$ of `GD` in @tbl-catalogue-z (`r fmt(abs(zt["truncation", "GD"]), 1)`) because `discriminatory_power()` centres on the null mean and divides by the null s.d., and $GD = 1 - \theta$. The +`r fmt(100 * chg_random, 2)` % against one subset is therefore not the quantity the $z$ measures. For $N_{e,\text{par}}$ the $|z|$ is
#' `r fmt(abs(zt["truncation", "Ne_parents"]), 1)` null s.d. for its far larger
#' change in $N_{e,\text{par}}$. A $z$ therefore says how detectable a selection is against random
#' sampling; it neither sizes a loss, which is $\alpha$ (@eq-catalogue-alpha), nor says
#' anything about gain.
#' 
#' Each $z$ divides by a standard deviation estimated from
#' `r nrow(null[["full"]])` random subsets (`B_full`). If the null distribution is
#' close to normal, which this chapter did not check, the relative standard error of
#' that standard deviation is $1/\sqrt{2(B_{full} - 1)}$ =
#' `r fmt(100 * rel_se_sd, 1)` %, so a $z$ of
#' `r fmt(zt["truncation", "GD"], 1)` carries a standard error of about
#' `r fmt(abs(zt["truncation", "GD"]) * rel_se_sd, 1)` and a $z$ of
#' `r fmt(zt["truncation", "F_drift"], 1)` one of about
#' `r fmt(abs(zt["truncation", "F_drift"]) * rel_se_sd, 1)`, before the
#' error of the null mean, which adds $1/\sqrt{B_{full}}$ =
#' `r fmt(1 / sqrt(nrow(null[["full"]])), 2)` in $z$ units. @tbl-era-signature-z of
#' @sec-genomic-era is computed with the same null call, and its truncation row is the
#' same selection.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-catalogue-seeds-z
#| tbl-cap: "Twenty founder draws (data seeds 1 to 20; `simulate_data()` with the book configuration and `seed` replaced), $n$ = 60 of $N$ = 625 hybrids, 25 + 25 lines, 2000 markers. Each z is against its own random-subset null (`null_distribution()`, `B` = 200, `B_full` = 300, seed 7), in null standard deviations: GD_cap, ANE_cap and lost_cap, the capped truncation (`sel_truncation_cap()`, each line used at most 4 times) on `GD`, `ANE` and `alleles_lost`; GD_trunc, Ne_trunc and Fdrift_trunc, the truncation on the index (`sel_truncation()`) on `GD`, `Ne_parents` and `F_drift`. Rows: smallest, median and largest z over the 20 draws. The null here is smaller than the 2000 + 1000 draws of @tbl-catalogue-z."
seed_z <- t(vapply(1:20, function(sd_) {
  cx <- simulate_data(utils::modifyList(book_cfg, list(seed = sd_)))
  nlf <- null_distribution(cx, n_sel, B = 200, B_full = 300, seed = 7)[["full"]]
  zz <- function(i, v) (metrics_full(i, cx)[[v]] - mean(nlf[, v])) / sd(nlf[, v])
  tc <- sel_truncation_cap(cx, n_sel); tr <- sel_truncation(cx, n_sel)
  c(GD_cap = zz(tc, "GD"), ANE_cap = zz(tc, "ANE"), lost_cap = zz(tc, "alleles_lost"),
    GD_trunc = zz(tr, "GD"), Ne_trunc = zz(tr, "Ne_parents"),
    Fdrift_trunc = zz(tr, "F_drift"))
}, numeric(6)))
fmt(rbind(min = apply(seed_z, 2, min), median = apply(seed_z, 2, stats::median),
          max = apply(seed_z, 2, max)), 2)

#' 
## -----------------------------------------------------------------------------
#| label: seedz-counts
#| output: false
# counts read in the text below; z < -2 is the loss side of |z| > 2
n_gd_abs  <- sum(abs(seed_z[, "GD_cap"]) > 2)
n_gd_loss <- sum(seed_z[, "GD_cap"] < -2)
stopifnot(n_gd_abs == n_gd_loss)       # every draw beyond 2 null s.d. is a loss, none a gain
ci_gd_loss <- binom.test(n_gd_loss, 20)[["conf.int"]]    # exact (Clopper-Pearson) 95 %
stopifnot(sum(seed_z[, "ANE_cap"] > 2) == 20)
# alpha of the capped truncation, 40 draws (chunk alpha-draws); z = -2 against the null cv
a_cap <- alpha_draws[, "alpha_cap"]; cv_draws <- alpha_draws[, "cv_gd"]
stopifnot(all(a_cap < 0.01))           # the sentence below reads "below 1 % on all 40"
# Monte Carlo error of one alpha: GD_ref is a mean of 300 random subsets, so its s.e. is
# sd/sqrt(300) and, to first order, alpha = 1 - GD/GD_ref moves by cv/sqrt(300) (delta
# method, GD of the selection held fixed; computed from the live cv of each draw, not measured
# by repeating the null)
mc_alpha <- cv_draws / sqrt(300)

#' 
#' Result. Over the twenty draws the $z$ of the capped truncation on `GD` ranges from
#' `r fmt(min(seed_z[, "GD_cap"]), 2)` to `r fmt(max(seed_z[, "GD_cap"]), 2)`
#' (median `r fmt(median(seed_z[, "GD_cap"]), 2)`) and exceeds 2 in absolute value on
#' `r n_gd_abs` of 20, every one of them a loss ($z < -2$), so the one-sided count is the
#' same; as a proportion of draws, exact 95 % interval
#' `r fmt(ci_gd_loss[1], 2)` to `r fmt(ci_gd_loss[2], 2)`. Its $z$ on `ANE` ranges from
#' `r fmt(min(seed_z[, "ANE_cap"]), 1)` to `r fmt(max(seed_z[, "ANE_cap"]), 1)` and
#' exceeds 2 on `r sum(seed_z[, "ANE_cap"] > 2)` of 20. For the truncation on the
#' index, $|z|$ of `F_drift` exceeds $|z|$ of `GD` on
#' `r sum(abs(seed_z[, "Fdrift_trunc"]) > abs(seed_z[, "GD_trunc"]))` of 20 draws and
#' $|z|$ of `Ne_parents` is below $|z|$ of `GD` on
#' `r sum(abs(seed_z[, "Ne_trunc"]) < abs(seed_z[, "GD_trunc"]))` of 20. On $\alpha$
#' (@eq-catalogue-alpha), the quantity the constraint acts on, the capped truncation has
#' $\alpha$ from `r fmt(100 * min(a_cap), 2)` % to `r fmt(100 * max(a_cap), 2)` % (median
#' `r fmt(100 * median(a_cap), 2)` %) over the 40 draws of chunk `alpha-draws`, below 1 % on
#' `r sum(a_cap < 0.01)` of the 40 and never near the 5 % of the example in
#' @sec-baseline; the s.d. of `GD` among random subsets is
#' `r fmt(100 * min(cv_draws), 2)` % to `r fmt(100 * max(cv_draws), 2)` % of $GD_{\text{ref}}$
#' on those draws.
#' 
#' Interpretation. The two quantities answer different questions. $z$ says how far the
#' capped truncation lies from random subsets of the same size in units of their spread;
#' the loss side of it is the count above, `r n_gd_loss` of 20 draws at $z < -2$. The
#' constraint of this book is one-sided and acts on $\alpha$ against a budget
#' $\alpha_{\max}$, not on $z$. On $\alpha$ the capped truncation stays below 1 % on every
#' one of the 40 draws, so a budget of 1 % or more, the 5 % of @sec-baseline included, would
#' not flag it on any of them, whatever its $z$. The 1 % is exploratory: it was read off after
#' the maximum (`r fmt(100 * max(a_cap), 2)` %) was seen, and is that maximum rounded up, not
#' a budget fixed beforehand. Each $\alpha$ also carries the Monte Carlo error of its own
#' 300-subset null, about $CV/\sqrt{300}$ = `r fmt(100 * median(mc_alpha), 2)` percentage
#' points at the median draw and `r fmt(100 * max(mc_alpha), 2)` at the largest (first-order
#' value from the live $CV$ of each draw, not measured by repeating the null), small against
#' the 1 % but of the order of the smallest $\alpha$ of the 40 (`r fmt(100 * min(a_cap), 2)` %), whose sign it could change. The two statements are compatible because
#' the spread of `GD` among random subsets is small (the coefficients of variation after @tbl-catalogue-z): $z = -2$ corresponds to an
#' $\alpha$ of about twice that coefficient of variation, `r fmt(100 * 2 * median(cv_draws), 2)` %
#' at the median. So "a constraint on `GD` alone would not flag the capped truncation" holds
#' for a budget on $\alpha$ of the size this chapter discusses, on these 40 draws, and fails
#' for a threshold at $z = -2$ on `r n_gd_loss` of 20 draws. The contrast in magnitude
#' between `GD` and `ANE` is the stable statement (`ANE` beyond 2 null s.d. on
#' `r sum(seed_z[, "ANE_cap"] > 2)` of 20 draws), and it is a statement about detectability
#' against random sampling: it does not size what the loss of representativeness costs in
#' gain, which this chapter does not measure. What limits it is the unit of replication, the
#' founder draw (20 for $z$, 40 for $\alpha$), the one subset size (60), the one scale
#' (25 + 25 lines, 2000 markers) and the smaller nulls (300 full draws for the $z$ here, so
#' each is noisier than one of @tbl-catalogue-z; 300 random subsets for the $\alpha$ of each
#' draw). That contrast between lenses is what @sec-choosing turns into a recommendation,
#' and it inherits this limit.
