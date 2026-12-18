#' # Which crosses, at which locations? Joint sparse allocation {#sec-joint}
#' 
# 04g-joint-allocation -- standalone script of the chapter 04g-joint-allocation.qmd
# Book: https://ederdbs.github.io/QG/04g-joint-allocation.html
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
js <- read.csv(book_data("joint_core_sweep.csv"))
jc <- read.csv(book_data("joint_contrasts.csv"))
jo <- read.csv(book_data("joint_optimiser.csv"))
r3 <- function(x) sprintf("%.3f", x)
strat_col <- c(random = "#d95f02", coverage = "#1b9e77", optimised = "#7570b3")
# sparse_vc() as the prose states it: SCA a quarter of (low) or equal to (high)
# a GCA variance; each GxL variance half its main effect, so the genetic
# correlation between locations is Vg / (Vg + VgxE) = 2/3 for every term.
for (sc in c("low", "high")) for (h in c(0.2, 0.3, 0.4)) local({
  v <- sparse_vc(h, sc)
  stopifnot(isTRUE(all.equal(v$s2s / v$s2f, if (sc == "low") 0.25 else 1)),
            isTRUE(all.equal(c(v$s2f / (v$s2f + v$s2fl), v$s2s / (v$s2s + v$s2sl),
                               v$Vg / (v$Vg + v$VgxE)), rep(2 / 3, 3))))
})
# Pooled paired contrast: mean of the cell differences, SE of that mean.
pooled <- function(ct, m = "acc_all", by = NULL) {
  x <- jc[jc$contrast == ct & jc$metric == m, ]
  g <- if (is.null(by)) list(all = x) else split(x, x[[by]])
  do.call(rbind, lapply(names(g), function(n) {
    y <- g[[n]]
    data.frame(group = n, cells = nrow(y), diff = mean(y$diff),
               se = sqrt(sum(y$se^2)) / nrow(y), positive = sum(y$diff > 0))
  }))
}
js$config <- with(js, ifelse(plan == "tester", "tester k=2",
                             paste0(plan, " c=", c)))
js$label <- paste0(js$config, ", ", js$k, " loc")
cell <- function(cfg, k, s, h, sca = "low", v = "acc_all")
  js[js$config == cfg & js$k == k & js$strategy == s & js$h2_plot == h &
       js$sca == sca, v]
# The circulant trade-off, coverage allocation (redrawn per replicate). Cells
# for different c are independent, so z uses both standard errors.
cc <- js[js$plan == "circulant" & js$strategy == "coverage", ]
cv <- function(c, h, sc, v = "acc_all")
  cc[cc$c == c & cc$h2_plot == h & cc$sca == sc, v]
zc <- function(c1, c2, h, sc, v = "acc_all")
  (cv(c1, h, sc, v) - cv(c2, h, sc, v)) /
    sqrt(cv(c1, h, sc, paste0(v, "_se"))^2 + cv(c2, h, sc, paste0(v, "_se"))^2)
zm <- mapply(zc, 2, 8, c(0.2, 0.4, 0.2, 0.4), c("low", "low", "high", "high"),
             MoreArgs = list(v = "acc_made"))
# Does a budget step grow with the SCA variance? Gap between two configurations
# at each SCA level, then high minus low; the four cells are independent, so
# the standard error of the difference of differences combines all four.
step <- function(c1, c2, h, sc)
  c(d = cv(c1, h, sc) - cv(c2, h, sc),
    se = sqrt(cv(c1, h, sc, "acc_all_se")^2 + cv(c2, h, sc, "acc_all_se")^2))
sca_dd <- function(c1, c2, h) {
  lo <- step(c1, c2, h, "low"); hi <- step(c1, c2, h, "high")
  c(lo = unname(lo["d"]), hi = unname(hi["d"]), dd = unname(hi["d"] - lo["d"]),
    se = unname(sqrt(lo["se"]^2 + hi["se"]^2)))
}
dd160 <- sapply(c("0.2" = 0.2, "0.4" = 0.4), function(h) sca_dd(8, 2, h))  # 160 v 40
dd80  <- sca_dd(4, 2, 0.2)                                                  # 80 v 40

#' 
#' @sec-mating chose **which crosses** to make from two pools, with the field
#' design held fixed. @sec-sparse chose **which locations** each hybrid goes to,
#' with the crossing plan taken as given (a 20 x 20 factorial of which 80 % of the
#' hybrids were planted). A programme makes both decisions out
#' of one budget, in the same season, and each changes what the other can do: a
#' cross that is not made cannot be planted anywhere, and a cross planted in one
#' location says nothing about the others except through its parents. This
#' chapter treats the two as one decision.
#' 
#' The search reported in @sec-joint-literature found strong methods for each
#' half but none that chooses the crosses and their locations together for a
#' two-pool hybrid programme -- an absence of evidence from one search, not a
#' proof of absence. The nearest treatments optimise the crosses and leave the
#' environments to the trial manager [@heslot2020; @kadam2021], or optimise the
#' environments for a fixed entry list [@cullis2020; @montesinoslopez2022ibd].
#' This is the second gap of @sec-mating-open, and it needs the female x male x
#' location connectivity metric @sec-sparse-limits asked for.
#' 
#' The results this chapter defends:
#' 
#' 1. **At a fixed budget, distinct crosses beat locations per cross for
#'    predicting all hybrids.** Spending 160 plots as 160 crosses at one location
#'    each beat 80 at two, which beat 40 at four, in direction in every scenario
#'    simulated; not every step is resolved (@sec-joint-results). The
#'    160-against-40 gap is larger with high than with low specific combining
#'    ability (SCA) variance in the point estimates, but the difference between the
#'    two gaps is `r sprintf("%+.3f", dd160["dd", "0.2"])` (s.e.
#'    `r sprintf("%.3f", dd160["se", "0.2"])`, z =
#'    `r sprintf("%.2f", dd160["dd", "0.2"] / dd160["se", "0.2"])`) at $h^2 = 0.2$
#'    and `r sprintf("%+.3f", dd160["dd", "0.4"])` (s.e.
#'    `r sprintf("%.3f", dd160["se", "0.4"])`, z =
#'    `r sprintf("%.2f", dd160["dd", "0.4"] / dd160["se", "0.4"])`) at 0.4: not
#'    detected in either (the second is below the two standard errors that this
#'    chapter takes as its bar for detection, @sec-joint-results). At
#'    $h^2 = 0.2$ the 80-against-40 step is smaller with high SCA
#'    (`r sprintf("%.3f", dd80["hi"])`) than with low (`r sprintf("%.3f", dd80["lo"])`),
#'    so no dependence on the SCA variance is established. These are three
#'    looks at one question (two values of $h^2$ and the second step), without
#'    a multiplicity correction; they are descriptive. For the crosses that were made the order of the
#'    extremes reverses (40 crosses at four locations against 160 at one), but
#'    not in every step: at $h^2 = 0.2$ and high SCA, 80 crosses at two locations
#'    do not beat 160 at one. The split of the budget is a statement about what
#'    will be selected.
#' 2. **Allocation strategy is a second-order decision.** With the plan and the
#'    locations per cross fixed, a placement that keeps as much of both pools as
#'    possible in each location (the `coverage` rule here, the closest analogue of
#'    the `parentage` allocation of @sec-sparse and not the same rule,
#'    @sec-joint-strategy) raises parent coverage substantially; its accuracy
#'    gain over random placement of the same plan,
#'    `r sprintf("%+.3f", pooled("coverage - random")$diff)` correlation points on the
#'    point estimate, is not detected.
#' 3. **The PEV criterion ranks plans, not placements.** The mean prediction
#'    error variance (PEV) of general combining ability (GCA), computable before
#'    planting, orders the budget splits much as accuracy does (@fig-joint-pev).
#'    An exchange search on it, stopped at 600 proposals before convergence,
#'    lowered PEV by a fraction of a percent and bought no detected accuracy
#'    pooled over all plans; within the tester family alone its gain passed two
#'    standard errors but not three, on four cells with one optimised design
#'    each.
#' 
#' ::: {.callout-note}
#' ## Where the numbers come from
#' 
#' The numbers of this chapter are reproducible from this repository; the
#' literature search of @sec-joint-literature is not (it was run against external
#' indexes in October 2026).
#' 
#' - **Live** results run at render time with `R/18_joint_allocation.R`, which
#'   builds the allocation matrix of `R/17_sparse_testing.R` with zero rows for
#'   crosses that are not made, so the R/17 simulator, mixed-model solve and
#'   connectivity diagnostics take it unchanged.
#' - **In-repo** results come from `Rscript book/scripts/regenerate.R joint`
#'   (`joint_core_sweep.csv`, `joint_contrasts.csv`, `joint_optimiser.csv`; the only
#'   recorded timings are the exchange searches of @tbl-joint-optimiser,
#'   `r sprintf("%.1f", sum(jo$sec_600[jo$sec_600 <= 600]) / 60)` minutes over the
#'   `r sum(jo$sec_600 <= 600)` cells below 600 s; byte identity of a rerun with the
#'   tracked files was not checked): 20 x 20 pools in half-sib families of four, eight
#'   locations, **known** variance components, 30 replicates per cell. Strategy
#'   comparisons are **paired**: within a replicate the designs share the plan
#'   and the true values.
#' 
#' There is no cached external study behind this chapter, unlike @sec-mating and
#' @sec-sparse.
#' :::
#' 
#' ## Why the two decisions are one {#sec-joint-why}
#' 
#' Write $n_F$ and $n_M$ for the female and male lines -- the pool-A and pool-B
#' candidates, $n_A$ and $n_B$, of @sec-mating -- $n_c$ for the number of distinct
#' crosses made, $L$ for the locations, $k$ for the number of locations each cross
#' is planted in (as in @sec-sparse; not the testers per pool of @sec-mating, which
#' appear in this chapter only in the label `tester k=2` of @fig-joint-budget), and $r$ for plots per cross per
#' location (not the plots a cross received in total, as in @sec-mating, which
#' differs by the factor $k$). Two letters are reused from other parts of the book:
#' $n_c$ is the DH lines per cross in @sec-stages, and $L$ the parent lines in
#' @sec-genomic-prediction; here $n_c$ counts crosses and $L$ counts locations
#' (@sec-notation). The field budget is
#' 
#' $$
#' B = n_c \, k \, r .
#' $$ {#eq-joint-budget}
#' 
#' @sec-mating varied $n_c$ (through the crosses per line $c$, $n_c = c\,n_F$ for
#' a circulant plan) at fixed $k$; @sec-sparse varied $k$ and the layout at fixed
#' $n_c$ (80 % of $n_F n_M$, that is 320 of 400 hybrids planted). At $r = 1$ --
#' the value used throughout the sweep below; unreplicated stage-1 trials exist,
#' for instance the alpha-lattice design without replications of @thomsen2026, but
#' this chapter does not claim it is the norm -- fixing $B$ ties the two
#' together: halving the crosses doubles the locations each one can see. The
#' nearest earlier look at this trade is result 6 of @sec-sparse-results, which at
#' equal plots compared testing every candidate at few locations against a
#' smaller factorial at more, and found the first better in the point estimates, with
#' four replicates and no step resolved after multiplicity correction. There the excluded
#' candidates are a smaller factorial, so their parents leave the data, and a
#' second stage with selection follows. Here every line stays in the data, the
#' unmade crosses are predicted from it, and the comparison is of stage-1
#' accuracy alone. Result 1 (@sec-joint-split) points the same way as result 6.
#' 
#' The two terms buy different things. More crosses sample more of the factorial
#' (in the circulant plans every line is in the data at every split; in the random
#' sparse plans of @sec-joint-results it is not, @sec-joint-criteria), which is what predicts the crosses never made
#' (@sec-mating-genomic; @melchinger2023). More locations per cross average that
#' cross's genotype x location deviations, $(g^f\ell)$, $(g^m\ell)$ and $(s\ell)$
#' in @eq-joint-model, over more environments, which is what sharpens the
#' estimate of a cross that was made. That is the expectation under the model of
#' @sec-joint-model, not a result of @sec-sparse: its result 2 held the
#' locations per hybrid fixed while widening the trial (the difference from
#' raising $k$ is drawn in @sec-joint-results), and its result 6 measured
#' selection after two stages, not the estimate of each made cross. A
#' parent's GCA is averaged over the locations of all its crosses, which an
#' allocation can widen without adding locations per cross. Which term matters
#' more depends on the SCA:GCA variance ratio, the genotype x location share of
#' the genetic variance and how well the relationship matrix links lines across
#' families -- the quantities a programme knows least about at stage 1.
#' 
#' ## The joint model {#sec-joint-model}
#' 
#' The model is @sec-sparse's, unchanged:
#' 
#' $$
#' y_{ijl} = \mu + \ell_l + g^f_i + g^m_j + s_{ij}
#'         + (g^f\ell)_{il} + (g^m\ell)_{jl} + (s\ell)_{ijl} + e_{ijl},
#' $$ {#eq-joint-model}
#' 
#' where $g^f_i$, $g^m_j$ and $s_{ij}$ are the $\mathrm{GCA}^f_i$, $\mathrm{GCA}^m_j$
#' and $\mathrm{SCA}_{ij}$ of @sec-sparse-foundations (the $g^A_i$, $g^B_j$ and
#' $s_{ij}$ of @sec-mating, with the female pool as A; @sec-notation), $\ell_l$ is the fixed effect of
#' location $l$, $g^f \sim N(\mathbf 0, \mathbf A_f\sigma^2_f)$,
#' $g^m \sim N(\mathbf 0, \mathbf A_m\sigma^2_m)$,
#' $s \sim N(\mathbf 0, (\mathbf A_f \otimes \mathbf A_m)\sigma^2_s)$, and the
#' three interactions with location carry the same kernels crossed with the
#' identity $\mathbf I_L$ over locations:
#' $(g^f\ell) \sim N(\mathbf 0, (\mathbf A_f \otimes \mathbf I_L)\sigma^2_{f\ell})$,
#' $(g^m\ell) \sim N(\mathbf 0, (\mathbf A_m \otimes \mathbf I_L)\sigma^2_{m\ell})$,
#' $(s\ell) \sim N(\mathbf 0, (\mathbf A_f \otimes \mathbf A_m \otimes \mathbf I_L)\sigma^2_{s\ell})$,
#' and $e_{ijl} \sim N(0, \sigma^2_e)$ i.i.d. In `sparse_vc()` these are `s2f`,
#' `s2m`, `s2s`, `s2fl`, `s2ml`, `s2sl` and `s2e`. $\sigma^2_f$ and $\sigma^2_m$ are
#' the $\sigma^2_{gA}$ and $\sigma^2_{gB}$ of @sec-mating and $\sigma^2_s$ its
#' $\sigma^2_s$ (the mapping is in @sec-sparse-foundations and in @sec-notation).
#' The target is the value in the
#' target population of environments, $g^f_i + g^m_j + s_{ij}$.
#' 
#' One simplification is inherited from @sec-sparse. With one plot per cross per
#' location, $(s\ell)_{ijl}$ and $e_{ijl}$ have the same incidence, but the
#' simulator draws $(s\ell)$ with the kernel of @eq-joint-model, correlated between related
#' crosses in one location, so a model could carry it as a structured term. The
#' analysis model does not: it absorbs it into an i.i.d. residual of variance
#' $\sigma^2_{s\ell} + \sigma^2_e$ (`vc$s2res`). The best linear unbiased prediction (BLUP) and every PEV below are
#' therefore exact for the *analysis* model, not for the generating one. With
#' known components the cost is measured directly, by a literal generalised least squares (GLS) solve that carries
#' the structured kernel, in the configuration of @tbl-joint-freq (@tbl-joint-misspec).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-misspec
#| tbl-cap: 'Accuracy over all 400 hybrids of the literal GLS BLUP with the simulated kernel $\mathbf A_f \otimes \mathbf A_m$ on $(s\ell)$ minus the same BLUP with the analysed kernel $\mathbf I$: mean paired difference in correlation between predicted and true genetic value, and its standard error, over 30 replicates. Circulant plan, 4 crosses per line, 20 x 20 pools in half-sib families of four, 8 locations, 2 locations per cross, coverage allocation, plot $h^2 = 0.4$, known components. Live.'
# Literal GLS BLUP of the target g^f + g^m + s, with (s l) given the kernel
# Ksl over the hybrids within a location: A_f x A_m as simulated, or I as
# analysed. Circulant c = 4, 20 x 20 half-sib pools, 8 locations, k = 2,
# plot h2 = 0.4; 30 paired replicates per SCA level.
ms <- local({
  n <- 20; nLoc <- 8; A <- relmat_halfsib(n, 5); AA <- kronecker(A, A)
  pf <- rep(seq_len(n), each = n); pm <- rep(seq_len(n), n)    # male fastest
  set.seed(41)
  M <- joint_alloc(design_circulant(n, n, c = 4), n, n, nLoc, k = 2,
                   strategy = "coverage")
  gls <- function(ph, vc, Ksl) {
    f <- pf[ph$hyb]; m <- pm[ph$hyb]; h <- ph$hyb
    same <- outer(ph$loc, ph$loc, "==")
    V <- vc$s2f * A[f, f] + vc$s2m * A[m, m] + vc$s2s * AA[h, h] +
      same * (vc$s2fl * A[f, f] + vc$s2ml * A[m, m] + vc$s2sl * Ksl[h, h]) +
      diag(vc$s2e, nrow(ph))
    X <- model.matrix(~ factor(ph$loc)); Vi <- solve(V)
    b <- solve(crossprod(X, Vi %*% X), crossprod(X, Vi %*% ph$y))
    C <- vc$s2f * A[pf, f] + vc$s2m * A[pm, m] + vc$s2s * AA[, h]
    drop(C %*% Vi %*% (ph$y - X %*% b))
  }
  vapply(c(low = "low", high = "high"), function(sca) {
    vc <- sparse_vc(0.4, sca)
    set.seed(42)
    d <- vapply(seq_len(30), function(r) {
      s <- sparse_simulate(M, n, n, vc, A, A)
      mis <- gls(s$pheno, vc, diag(n * n))
      # The I-kernel GLS is the analysis model: it must equal sparse_blup().
      if (r == 1) stopifnot(isTRUE(all.equal(mis,
        sparse_blup(s$pheno, n, n, nLoc, vc, A, A)$blup, tolerance = 1e-8)))
      cor(gls(s$pheno, vc, AA), s$g_target) - cor(mis, s$g_target)
    }, 0)
    c(diff = mean(d), se = sd(d) / sqrt(length(d)))
  }, c(diff = 0, se = 0))
})
knitr::kable(data.frame(SCA = colnames(ms), fmt(t(ms), 6), row.names = NULL),
             col.names = c("SCA level", "Mean difference", "SE"))

#' 
#' Carrying the structured kernel changes accuracy over all hybrids by
#' `r sprintf("%+.5f", ms["diff", "low"])` (SE `r sprintf("%.5f", ms["se", "low"])`)
#' at low SCA and `r sprintf("%+.5f", ms["diff", "high"])`
#' (SE `r sprintf("%.5f", ms["se", "high"])`) at high SCA: nothing detectable,
#' because $\sigma^2_{s\ell}$ is a small share of the residual
#' (`r sprintf("%.0f", 100 * with(sparse_vc(0.4, "low"), s2sl / s2res))` % and
#' `r sprintf("%.0f", 100 * with(sparse_vc(0.4, "high"), s2sl / s2res))` %) and half-sib
#' relationships of 0.25 give the kernel off-diagonals of at most 0.25. The check
#' covers one plan at $h^2 = 0.4$; stronger relationships or a larger
#' $\sigma^2_{s\ell}$ would need it repeated.
#' 
#' What is new is only the incidence. A crossing plan $P \subset \{1..n_F\} \times
#' \{1..n_M\}$ and an allocation give a 0/1 matrix $M$ of size $n_F n_M \times L$
#' whose row is zero when $(i, j) \notin P$ and sums to $k$ otherwise. The R/17
#' functions take such an $M$ directly; unmade crosses are predicted through
#' $\mathbf A_f$, $\mathbf A_m$ and the GCA they share with made crosses -- the
#' prediction of never-planted hybrids that @sec-sparse-validation calls CV1
#' (T2 of @sec-mating-genomic when both parents are in made crosses, T1 or T0
#' otherwise, as in the callout of @sec-sparse-what; @sec-genomic-prediction calls
#' the T2 case CV2), produced by the plan rather than by a mask. This chapter names
#' the class by its T-level. In the circulant plans every line is crossed, so every
#' unmade cross is T2 (the `Not made` column of @tbl-joint-made); the random sparse
#' plans can leave a line uncrossed, and their unmade crosses then include T1 and T0.
#' 
## -----------------------------------------------------------------------------
#| label: joint-incidence
p <- design_circulant(6, 6, c = 2)            # 12 of 36 possible crosses
set.seed(21)
M <- joint_alloc(p, 6, 6, nLoc = 3, k = 1, strategy = "coverage")
stopifnot(sum(M) == nrow(p) * 1, all(rowSums(M) %in% c(0, 1)))  # N_P = n_c k
c(crosses_made = sum(rowSums(M) > 0), plots = sum(M), per_location = colSums(M))

#' 
#' ## What the literature offers {#sec-joint-literature}
#' 
#' Two searches were run: in October 2026 the Consensus index (Semantic Scholar,
#' OpenAlex, PubMed), Crossref and a general web search, reaching bioRxiv and the
#' Crop Science / Plant Genome literature; on 20 October 2026, PubMed directly.
#' Terms combined *sparse testing*, *multi-environment trial*, *allocation of
#' genotypes / hybrids to environments*, *incomplete factorial*, *mating design*,
#' *training set optimisation*, *CDmean*, *A-optimality* and *genetic
#' relatedness*, with and without *hybrid* and *maize*, then genotype-based
#' allocation (*stratified* or *representative* allocation, *population
#' structure* in training-set and trial design, *anticlustering*). Nine families
#' emerge (@tbl-joint-literature); none was built for the joint problem and each
#' supplies a piece. The training-set optimisation tools of @akdemir2021 and
#' @isidroysanchez2021 could in principle select genotype-environment pairs, but
#' none of the papers found does so for a crossing plan.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-literature
#| tbl-cap: "Current approaches, what each optimises, and what each holds fixed. The last column is the piece the joint problem borrows."
lit <- data.frame(
  Approach = c("Model-based design with relatedness",
               "CD / PEV criteria for multi-environment trials",
               "Choosing hybrids to create and phenotype",
               "Entries against replication, with markers",
               "Allocation by incomplete-block principle",
               "Environment structure in allocation",
               "Sparse factorials and sparse testcrossing",
               "Representing structure in a training set",
               "Representing structure in every environment"),
  Optimises = c("Entry placement in plots and environments (A-optimality on the mixed-model equations)",
                "Multi-environment design, forecast under a G x E model",
                "Which single crosses to make and phenotype",
                "Progeny phenotyped against plots per progeny in a preliminary yield trial",
                "Which lines go to which environment",
                "Which environments to sample; replication and sparsity across mega-environments",
                "Crosses per line, testers per family",
                "Which candidates to phenotype: every subgroup or region of the genetic space sampled, or the set targeted at a given test set",
                "Which members of each family go to each environment; partition into equivalent groups"),
  `Held fixed` = c("The entry list", "The entry list", "The environments",
                   "The family", "The entry list", "The entry list",
                   "The environments", "The candidate set and the environments",
                   "The entry list"),
  Borrowed = c("The criterion (PEV of GCA)", "Reliability forecast before planting",
               "Search over a binary design of crosses; genotype-based choice of training hybrids",
               "The budget split", "Balance of location loads",
               "Locations are not exchangeable", "Parent coverage, connectivity",
               "Stratified and uniform sampling of structure; targeting the set to be predicted",
               "Equal subgroup shares and allele frequencies per location"),
  Refs = c("@butler2014; @cullis2020; @lisle2021", "@rio2022",
           "@heslot2020; @kadam2021; @guo2019", "@endelman2014",
           "@montesinoslopez2022ibd; @montesinoslopez2023; @montesinoslopez2023genes; @montesinoslopez2024; @lell2021; @mothukuri2025",
           "@rincent2017; @gonzalezbarrios2019; @hoefler2026",
           "@seye2020; @lorenzi2022; @melchinger2023; @gonzalezdieguez2026",
           "@isidro2015; @bustoskorts2016; @berro2019; @ou2019; @akdemir2019; @debeukelaer2018",
           "@atanda2021; @papenberg2021"),
  check.names = FALSE)
knitr::kable(lit, row.names = FALSE,
             col.names = c("Approach", "Optimises", "Held fixed", "Borrowed", "References"))

#' 
#' **Optimising the field for a given entry list** (rows 1, 2, 5, 6) supplies the
#' criterion. @cullis2020 build model-based designs for multi-environment trials, with the
#' genetic relationship between entries in the model and analysed on 34 trials; the
#' A-optimality criterion that this chapter takes from @butler2014 is stated here
#' from the general design literature, not from a reading of the full text, and
#' neither the comparison with designs built for unrelated entries nor Butler's
#' pairwise-difference A-value (below) was verified for this book; @lisle2021
#' propose D-optimality as a diagnostic that better forecasts the precision of the
#' variance-parameter estimates under restricted maximum likelihood (REML); @rio2022 extend CDmean, the mean coefficient of
#' determination [@rincent2012], to genotype x environment (G x E)
#' models, so reliability can be forecast before planting. The criterion of this
#' chapter is that framework restricted to GCA. Incomplete-block allocation of
#' lines to locations beat random allocation by 1.4 to 26.5 % in mean squared
#' error [@montesinoslopez2022ibd] and was best with random close behind
#' [@montesinoslopez2023]; two of four allocation methods were slightly better,
#' with accuracy barely lower at a 15:85 training-testing split
#' [@montesinoslopez2023genes]; and at equal environments per line
#' incomplete blocks performed better than random and were *less variable*
#' [@montesinoslopez2024] -- the second a worst-case property a mean accuracy
#' does not show. @lell2021 (1,604 wheat
#' hybrids) found equal subgroups in overlapping subsets of environments one
#' promising design, with high accuracy and low variability;
#' @mothukuri2025 guided the split by relatedness to fully tested maize lines,
#' with a weak correlation (0.20 to 0.31) between relatedness and accuracy. The
#' overlap question is @sec-sparse-overlap's [@jarquin2020; @crespoherrera2021;
#' @lubanga2025; @atanda2022]. Which environments to sample is a further choice:
#' sets chosen with a crop-growth-model criterion estimated wheat phenology
#' parameters better than random sets twice as large [@rincent2017],
#' a moderate mega-environmental allocation could potentially raise selection
#' response by up to 43 % for the same resources [@gonzalezbarrios2019], and @hoefler2026 optimise its replication and
#' sparsity by simulation. The locations here are exchangeable, which a real
#' target population of environments is not.
#' 
#' **Choosing entries and crosses for given environments** (rows 3, 4, 7)
#' supplies the search and the coverage logic. @kadam2021 report that optimising
#' PEV or CDmean over *all possible* single crosses, not only those made, raised
#' the *expected* prediction accuracy of the training set (a model forecast, not a
#' realised accuracy) and conclude that it may be worthwhile; @heslot2020, the closest methodological precedent, choose
#' which hybrid combinations to create and phenotype under a budget, and extend the
#' choice to designing a population before crossing (their published abstract; the
#' maize application and the differential-evolution optimiser are those of its
#' preprint title and were not verified in the published version);
#' @guo2019 chose hybrid training sets from the parents' genotypes: the designs
#' beat random sampling and PEV- or CD-based methods on 276 maize hybrids and were
#' validated on wheat and rice, with training sets of 2 to 13 % of the hybrids
#' (abstract; full text not read). @endelman2014 asked the budget question within fixed
#' biparental barley and maize families, choosing no cross: an unbalanced design
#' over several locations predicted better than every entry in one, and up to 250
#' yield-plot equivalents per family the optimum did not genotype more progeny
#' than were phenotyped (its relation to result 1 is in @sec-joint-split).
#' Sparse factorials trained hybrid prediction as well as tester designs, and for
#' some traits better [@seye2020; @lorenzi2022]. How many crosses per line to
#' allow depends on what is predicted: @lorenzi2022 reduce the hybrids per line,
#' @seye2020 report a small effect of the contribution number, and
#' @melchinger2023 find that one cross per line gives the highest accuracy for
#' hybrids with neither parent yet crossed (their H0) and for the GCA of lines never
#' crossed, and the lowest for hybrids with one or both parents already crossed
#' (H1 and H2) and for the GCA of lines already crossed, with an optimum that depends on the size and
#' resources of the programme (abstracts; the same trade-off that result 1 turns on). @gonzalezdieguez2026 instead
#' spread three to five testers sparsely among full-sibs (sparse testcrossing),
#' which beat a single tester at an equal number of testcrosses and was matched,
#' not beaten, by an approximate incomplete factorial (@sec-sparse-testcross).
#' @thomsen2026 is observational: sparse, unreplicated multi-environment data
#' from a commercial winter oilseed rape hybrid programme, covering 1.67 % of
#' mother x father combinations, which a GCA + SCA model still predicted
#' (@sec-mating-sparse).
#' @schoemaker2024, trading testers against environments in maize, found three to
#' five well-chosen environments match ten random ones -- the closest empirical
#' look at one corner of the joint budget.
#' 
#' **Representing genetic structure** (rows 8, 9) supplies the balancing
#' objective. For training sets, stratified sampling suited strong structure
#' (rice) and CDmean, or CDmean within subpopulations, mild structure [wheat, all
#' traits but test weight and heading date; @isidro2015]; uniform sampling of the
#' genetic space beat stratified and random sampling and matched maximising CD in
#' maize and wheat, with all methods alike in strongly structured rice
#' [@bustoskorts2016]; and stratified sampling with a marker-effect-weighted
#' relationship matrix was best for forward prediction [@berro2019]. @ou2019 derived a
#' new optimality criterion from Pearson's correlation between the genomic
#' estimated breeding values and the phenotypic values of a test set, under a
#' ridge-regression whole-genome model, applicable to data with varying degrees
#' of population structure; they illustrate it on rice (strong structure) and
#' wheat (mild structure), implement it in the R package TSDFGS, and report it
#' advantageous over existing methods. @akdemir2019 compared targeted training
#' sets, optimised using the genotypes of the test set, with untargeted ones, and
#' found the targeted sets gave the highest accuracies. Core Hunter
#' [@debeukelaer2018] selects subsets on allele-frequency and distance criteria.
#' All of these choose which candidates to phenotype.
#' 
#' Representation *per environment* has one precedent. @atanda2021 chose by
#' CDmean which members of each full-sib family go to each environment, so that
#' every biparental population is represented everywhere (their CV2), against
#' predicting new populations tested in some environments only (CV1). Accuracy
#' was similar. Their case for CV2 is about the data (every family phenotyped
#' everywhere, a complete historical record), and their gain from grouping
#' environments by growing and management conditions is a finding about the
#' environments. Nor is CV1 against CV2 a controlled test of representation: the
#' two differ in what is predicted (new populations against the unphenotyped half
#' of phenotyped families) as well as in how families are spread.
#' The formal object behind balancing is k-means
#' anticlustering [@papenberg2021], partitioning a set into groups of prescribed
#' size that are as alike as possible.
#' 
#' Why balance at all is therefore this chapter's own inference, with no direct
#' empirical test in either direction. Genomic prediction across a maize hybrid
#' diversity panel came mostly from differences in mean between breeding
#' populations [predicting each from the others gave 0.12 for grain yield;
#' @windhausen2012], so subgroup means are much of what is predicted. Under the
#' model of @sec-joint-model, with fixed location effects and a connected design,
#' concentrating one subgroup's crosses in a few locations does not bias the BLUP
#' of its mean; it inflates the PEV of contrasts between subgroups, which pass
#' through the effects of locations they do not share. Bias needs a systematic subgroup x
#' location interaction the analysis model does not carry: the GCA x location
#' terms, correlated within a family through $A_f$, carry a *random* family x
#' location interaction with mean zero, not a systematic one. Against the presumption,
#' @fernandezgonzalez2023 found in a benchmark of training-set optimisers that a
#' diverse training set made prediction robust to structure and clustering
#' information was less effective. None of these papers allocates a crossing
#' plan.
#' 
#' The gap is therefore precise. The criteria (PEV and CD with relatedness) and
#' the search methods (exchange algorithms, differential evolution) exist, and
#' each half has been optimised separately. Missing is the object that holds the
#' crossing plan and the allocation under one budget, and evidence on how to
#' split it.
#' 
#' ## Design criteria computable before planting {#sec-joint-criteria}
#' 
#' Two quantities can be read off $M$ before a seed is sown.
#' 
#' **The mean PEV of GCA.** The left-hand side of the mixed-model equations
#' depends on the design alone, so the prediction error variance of every GCA
#' effect is known before any phenotype exists. `joint_pev()` returns its mean
#' over the $n_F + n_M$ GCA effects, the trace of the GCA block of the inverted
#' coefficient matrix divided by its order, exact for the analysis model of
#' @sec-joint-model with known components. It is not the criterion of Box 4 of @sec-sparse-connectivity, which is the mean PEV
#' of the hybrids' target values converted to a reliability; this one is the mean over
#' the GCA effects, needs the plan, and is the one the sweep below ranks. It is an A-type criterion on the
#' effects themselves, not the mean PEV of pairwise differences between effects
#' used as the A-value in model-based design [@butler2014]; the two differ by the
#' covariance terms and need not rank designs identically. @tbl-joint-live shows it
#' ranking allocations of one plan. It is blind to SCA and to the difference
#' between predicting made and unmade crosses.
#' 
#' **Two component counts.** A single graph with females, males and locations as
#' nodes is the obvious female x male x location metric, and it is wrong: a
#' location node joins every parent planted there, so at one location it reports
#' one component for any plan, two disconnected North Carolina design II (NC II) blocks included (the design
#' is attributed to @comstock1948, an attribution not verified for this book, as in
#' @sec-hp-cycle and @sec-mating). A shared
#' location links only *sums* of GCA. `joint_connectivity()` therefore returns two
#' counts alongside the R/17 diagnostics:
#' 
#' - `n_comp_cross`, the components of the female x male graph of the crosses
#'   that receive a plot, pooled over locations. At one location it is exactly
#'   the bipartite count of @sec-mating-connectivity.
#' - `n_comp_loc`, the components of the location graph in which two locations
#'   are joined when they share a parent, over the locations that receive at
#'   least one plot: a location with no plot is not a node of that graph, so
#'   neither count flags an empty location.
#' 
#' Both equal to 1 is *necessary* for GCA and location contrasts to be linked by
#' data, and the pair is not two independent conditions: `n_comp_cross = 1`
#' implies `n_comp_loc = 1` (over the locations that have a plot). Locations split
#' into two sets sharing no parent would put each planted cross wholly in one
#' set, disconnecting the cross graph. So `n_comp_loc > 1` occurs only with
#' `n_comp_cross > 1`, and what `n_comp_loc` adds is where such a split runs: along
#' locations (`n_comp_loc > 1`, blocks grown apart) or within them. Neither count is sufficient, and
#' the pair does not detect confounding of GCA with location. With 2 x 2 pools,
#' two locations and $k = 1$, the crosses (1,1) and (1,2) at location 1 and
#' (2,1) and (2,2) at location 2 give `n_comp_cross = 1` and `n_comp_loc = 1`,
#' yet the female contrast is the location contrast: the fixed-effects matrix of
#' location, female and male is rank-deficient by one (@tbl-joint-alias; a third,
#' empty location added to that example leaves both counts at 1, checked in the
#' same chunk). A check
#' that would detect this is the rank of that matrix over the planted plots;
#' `joint_connectivity()` does not compute it. The two counts are therefore a
#' screen, not the female x male x location metric @sec-sparse-limits asked for,
#' which remains open.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-alias
#| tbl-cap: "Connected by both counts, yet the female GCA contrast is aliased with the location contrast. 2 x 2 pools, two locations, one location per cross. Live."
pix <- list(f = rep(1:2, each = 2), m = rep(1:2, 2))  # male fastest, as in R/17
Ma <- cbind(loc1 = as.integer(pix$f == 1), loc2 = as.integer(pix$f == 2))
cn <- joint_connectivity(Ma, 2, 2)
cells <- which(Ma == 1L, arr.ind = TRUE)
Xa <- model.matrix(~ loc + f + m,
                   data.frame(loc = factor(cells[, 2]), f = factor(pix$f[cells[, 1]]),
                              m = factor(pix$m[cells[, 1]])))
rk <- qr(Xa)$rank
stopifnot(cn[["n_comp_cross"]] == 1, cn[["n_comp_loc"]] == 1, rk == ncol(Xa) - 1)
# A third location with no plot is not a node: both counts stay at 1.
ce <- joint_connectivity(cbind(Ma, loc3 = 0L), 2, 2)
stopifnot(ce[["n_comp_cross"]] == 1, ce[["n_comp_loc"]] == 1)
knitr::kable(data.frame(female = pix$f, male = pix$m, Ma), row.names = FALSE,
             col.names = c("Female", "Male", "Location 1", "Location 2"))

#' 
#' The chunk asserts both counts equal to 1 and a rank of `r rk` for
#' `r ncol(Xa)` columns.
#' 
## -----------------------------------------------------------------------------
#| label: joint-uncrossed
# Share of random sparse plans (20 x 20) with at least one uncrossed line.
uncrossed <- function(p, n) {
  any(tabulate(p[["parent1"]], n) == 0 | tabulate(p[["parent2"]], n) == 0)
}
n_unc <- 20000
unc <- c(c4 = NA, c8 = NA)
set.seed(21)
unc[["c4"]] <- mean(replicate(n_unc, uncrossed(design_random_sparse(20, 20, c = 4), 20)))
set.seed(22)
unc[["c8"]] <- mean(replicate(n_unc, uncrossed(design_random_sparse(20, 20, c = 8), 20)))
# A c = 4 plan with an uncrossed line passes both counts.
set.seed(23)
repeat {
  pu <- design_random_sparse(20, 20, c = 4)
  du <- design_diagnostics(pu, 20, 20)
  if (uncrossed(pu, 20) && du[["components"]] == 1) break
}
cn_u <- joint_connectivity(joint_alloc(pu, 20, 20, nLoc = 8, k = 2, strategy = "coverage"),
                           20, 20)
stopifnot(cn_u[["n_comp_cross"]] == 1, cn_u[["n_comp_loc"]] == 1, !du[["connected"]])

#' 
#' Neither count sees a line that receives no cross. `design_random_sparse()`
#' draws $\mathrm{round}(c\,n_F)$ cells of the factorial without a per-line
#' guarantee, so a line can go uncrossed; `design_components()` labels it unused
#' and both counts are taken over the lines in use. In `r format(n_unc, big.mark = ",")` random sparse plans on
#' the 20 x 20 pools of @sec-joint-results, the share with at least one uncrossed
#' line was `r sprintf("%.3f", unc[["c4"]])` at 4 crosses per line and
#' `r sprintf("%.3f", unc[["c8"]])` at 8 (@tbl-mating-matched-c reports the same
#' quantity for 200 x 200 pools and 2 to 10 crosses per line). One c = 4 plan with an uncrossed line,
#' allocated by coverage to eight locations at two per cross, returns
#' `n_comp_cross` = `r cn_u[["n_comp_cross"]]` and `n_comp_loc` =
#' `r cn_u[["n_comp_loc"]]`. `design_diagnostics()` flags it (`connected` is
#' `FALSE` because `lines_A` or `lines_B` falls short of the pool). Within the
#' random family, therefore, moving from 8 to 4 crosses per line changes the
#' number of lines in the data as well as the split, and the two random
#' configurations of @sec-joint-results do not isolate the split; the circulant
#' plans, which cross every line $c$ times, do.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-live
#| tbl-cap: "One crossing plan (circulant, 3 crosses per line, 10 x 10 pools in half-sib families of five), three allocations over 4 locations at 2 locations per cross; plot $h^2 = 0.3$, low SCA, known components, one allocation per strategy. Mean PEV of GCA (lower is better), share of each pool present per location, and the two component counts. Live."
set.seed(11)
vc <- sparse_vc(0.3); A <- relmat_halfsib(10, 2)
p <- design_circulant(10, 10, c = 3)
live <- do.call(rbind, lapply(names(strat_col), function(s) {
  M <- joint_alloc(p, 10, 10, nLoc = 4, k = 2, strategy = s, vc = vc,
                   Af = A, Am = A, n_iter = 100)
  cn <- joint_connectivity(M, 10, 10)
  data.frame(strategy = s, plots = sum(M), pev_gca = joint_pev(M, 10, 10, vc, A, A),
             fem_cover = cn$fem_cover, male_cover = cn$male_cover,
             n_comp_cross = cn$n_comp_cross, n_comp_loc = cn$n_comp_loc)
}))
knitr::kable(fmt(live, 4), row.names = FALSE,
             col.names = c("Strategy", "Plots", "Mean PEV of GCA", "Female coverage",
                           "Male coverage", "`n_comp_cross`", "`n_comp_loc`"))

#' 
#' ### Allele frequencies per location {#sec-joint-freq}
#' 
#' Neither criterion of @sec-joint-criteria reads a genotype. A plan can be connected and low in
#' PEV and still send most crosses of one subgroup to a few locations, which
#' costs precision in subgroup contrasts, or bias under a subgroup x location
#' interaction the model omits (@sec-joint-literature gives the argument and the
#' evidence on both sides). The quantity that sees the imbalance is computed from
#' the hybrids' marker genotypes, and its algebra is exact.
#' 
#' **The decomposition.** Let $\mathbf X_P$ be the hybrid marker matrix of the
#' planted plots: one row $\mathbf x_u$ per plot $u$ (a cross planted at $k$
#' locations appears $k$ times) and $N_{SNP}$ markers coded 0/0.5/1 as everywhere
#' in this book ($N_{SNP}$ is the symbol of @meuwissen2020, used as a second symbol for the
#' number of markers because $m$ marks the male pool; @sec-notation). It
#' has $N_P = n_c k r$ rows, the budget in plots. Write $n_l$ for the plots at
#' location $l$, $\bar{\mathbf p}_l$ for their allele frequencies (column means)
#' and $\bar{\mathbf p}$ for those of all planted plots. Summing the one-way
#' analysis-of-variance identity over markers,
#' 
#' $$
#' \sum_u \lVert \mathbf x_u - \bar{\mathbf p} \rVert^2
#' = \sum_l \sum_{u \in l} \lVert \mathbf x_u - \bar{\mathbf p}_l \rVert^2
#' + SS_B,
#' \qquad
#' SS_B = \sum_l n_l \lVert \bar{\mathbf p}_l - \bar{\mathbf p} \rVert^2 ,
#' $$ {#eq-joint-ssb}
#' 
#' with $SS_B$ the between-location sum of squares, summed over markers.
#' 
#' The plan and $k$ fix the rows of $\mathbf X_P$, hence the left-hand side; an
#' allocation only decides which location each row goes to. Minimising $SS_B$ is
#' therefore maximising the within-location sum, the k-means objective, which is
#' what @papenberg2021 call k-means anticlustering: groups of prescribed size
#' (which carries the loads $n_l$) made as alike as possible. What their
#' formulation does not carry is the item structure: here each cross enters as
#' exactly $k$ copies that must go to $k$ different locations, whereas
#' anticlustering assigns every item once and independently.
#' 
#' On $\mathbf X_P$, $SS_B/(N_P N_{SNP})$ is the plot-weighted mean squared
#' deviation of a location's allele frequencies from the pooled ones. On a 0/1
#' matrix $\mathbf Z$ with one column per subgroup (a family, a heterotic
#' subgroup, a female-family x male-family class) the column means are subgroup
#' shares, and minimising $SS_B$ equalises them. The two objectives differ;
#' @tbl-joint-freq measures both.
#' 
#' **The diversity lens.** The gene diversity of location $l$'s plots,
#' $GD_l = 1 - \theta_l$ over the molecular coancestry of @sec-f-molecular, is
#' $\frac{1}{N_{SNP}} \sum_v 2\bar p_{lv}(1 - \bar p_{lv})$ over markers $v$,
#' Nei's gene diversity at the location's frequencies (@sec-identity; @nei1973,
#' abstract level: the equation was not read in the original).
#' Because $2p(1-p)$ is quadratic in $p$, the decomposition carries over exactly:
#' 
#' $$
#' \sum_l \frac{n_l}{N_P}\, GD_l \;=\; GD_P - \frac{2\,SS_B}{N_P\, N_{SNP}},
#' $$ {#eq-joint-gd}
#' 
#' with $GD_P$ the gene diversity of all planted plots. Take the locations as the
#' subpopulations of @sec-subdivided and weight them, as that chapter weights
#' the subpopulations of @caballero2002, by their share $N_i/N_T = n_l/N_P$ of the plots. Then $GD_P$ is
#' $GD_T = 1 - \bar f$, the left-hand side is $GD_{WS} = 1 - \tilde f$, and
#' 
#' $$
#' \frac{2\,SS_B}{N_P\, N_{SNP}} = GD_{BS} = \tilde f - \bar f
#' $$ {#eq-joint-gdbs}
#' 
#' exactly, for any loads; it is also the $\bar D$ in @sec-subdivided's $F_{ST}$,
#' and, by the standard definition, Nei's $D_{ST} = H_T - H_S$ [@nei1973] with $H_S$ the plot-weighted mean of
#' the location diversities (the plain mean under equal loads). $SS_B$ differs
#' from all of these only by the factor $N_P N_{SNP}/2$. Between heterotic pools
#' this component is the heterosis engine, to be preserved; between the
#' locations of one trial it is a nuisance, to be minimised.
#' 
#' **The base.** $SS_B$ is centred on $\bar{\mathbf p}$, the planted set's own
#' frequencies, not on a frozen base $\mathbf p_0$ (@sec-era-step1). Against
#' $\mathbf p_0$ -- here the frequencies of the complete factorial of candidate
#' lines --
#' 
#' $$
#' \sum_l n_l \lVert \bar{\mathbf p}_l - \mathbf p_0 \rVert^2
#' = SS_B + N_P \lVert \bar{\mathbf p} - \mathbf p_0 \rVert^2 ,
#' $$ {#eq-joint-base}
#' 
#' and the second term is fixed by the crossing plan, so with the plan fixed the
#' two bases rank allocations identically. That term is the plan's departure from
#' the pool in the *drift* lens: $\lVert \bar{\mathbf p} - \mathbf p_0 \rVert^2$
#' is the numerator of $F_{drift}$ (@sec-era-step2; @meuwissen2020) before each
#' marker is standardised by $p_{0}(1 - p_{0})$, with the planted set in the
#' place of cycle $t$. It is not a loss of gene diversity, which the book keeps
#' in the other lens: per marker
#' $GD(p_0) - GD(\bar p) = 2(p_0 - \bar p)(1 - p_0 - \bar p)$, whose sign depends
#' on which side of $1/2$ the two frequencies sit.
#' $SS_B$ belongs to the allocation, the drift term to the crossing plan
#' (@sec-mating-connects).
#' 
#' @tbl-joint-freq computes all of this for one plan at the scale of the sweep
#' of @sec-joint-results, under four allocations: random; coverage; an exchange search that swaps
#' two plots between locations when $SS_B$ falls (loads and $k$ unchanged); and
#' the same search on $[\mathbf X_P,\; w\mathbf Z]$, the markers with the
#' female-family x male-family indicators appended and $w$ set so that both
#' blocks carry the same total sum of squares over the planted plots. Rows:
#' `between_pct`, $100\,SS_B$ over the marker sum of squares; `rms_dp`,
#' $\sqrt{SS_B/(N_P N_{SNP})}$; `gd_short_pct`, the shortfall of the
#' plot-weighted mean $GD_l$ from $GD_P$, in % of $GD_P$; `groups_between_pct`,
#' `between_pct` on $\mathbf Z$; `families` and `family_pairs`, the share of each
#' pool's parent families, and of the plan's family classes, present per
#' location; `fem_cover` and `pev_gca` as in @tbl-joint-live. The chunk asserts
#' the decomposition (@eq-joint-ssb), the $GD$ identity (@eq-joint-gd) on
#' $\mathbf f$ and $GD_{BS} = 2\,SS_B/(N_P N_{SNP})$ (@eq-joint-gdbs) for every
#' allocation, and the change of base (@eq-joint-base), which has power only on
#' the random sparse plan checked after the table (a circulant plan uses every
#' line equally often, so its drift term is zero). No accuracy is computed. The
#' marker panel is simulated for this table alone: each pool is a mixture of a
#' family-founder allele and an unrelated gamete at independent loci with
#' $q \sim U(0.1, 0.9)$ per pool and no control of the divergence between pools; it
#' is not the generator of @sec-simulating-crosses.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-freq
#| tbl-cap: "Allele-frequency balance across locations for one crossing plan (circulant, 4 crosses per line, 20 x 20 pools in half-sib families of four, 8 locations, 2 locations per cross, 160 plots, 500 markers) under four allocations (columns). Rows are defined in @sec-joint-freq. Mean of five allocations, one simulated marker set. Live."
nF <- 20; nM <- 20; nLoc <- 8; nfam <- 5; n_snp <- 500
fam <- rep(seq_len(nfam), each = nF / nfam)
# A DH line carries its family's common parent at each marker with probability
# 1/2, else an unrelated gamete; a hybrid is the mean of its two parents (0/0.5/1).
dh_pool <- function(q) {
  par <- matrix(rbinom(nfam * n_snp, 1, rep(q, each = nfam)), nfam)
  ifelse(matrix(runif(nF * n_snp) < 0.5, nF), par[fam, ],
         matrix(rbinom(nF * n_snp, 1, rep(q, each = nF)), nF))
}
set.seed(31)
U <- dh_pool(runif(n_snp, 0.1, 0.9)); V <- dh_pool(runif(n_snp, 0.1, 0.9))
pix <- list(f = rep(seq_len(nF), each = nM), m = rep(seq_len(nM), nF))  # male fastest
Xh <- (U[pix$f, ] + V[pix$m, ]) / 2
p0 <- colMeans(Xh)                      # frozen base: the complete factorial
pl <- design_circulant(nF, nM, c = 4)
A <- relmat_halfsib(nF, nfam); vc <- sparse_vc(0.3)
ss <- function(Z) sum(sweep(Z, 2, colMeans(Z))^2)
between <- function(Z, g) {             # SS_B for the rows of Z grouped by location g
  n <- tabulate(g, nLoc)
  sum(n * rowSums(sweep(rowsum(Z, g) / n, 2, colMeans(Z))^2))
}
freq_terms <- function(M) {
  cl <- which(M == 1L, arr.ind = TRUE); X <- Xh[cl[, 1], ]; g <- cl[, 2]
  n <- tabulate(g, nLoc); NP <- nrow(X); SSB <- between(X, g)
  W <- sum(vapply(split(seq_len(NP), g), function(r) ss(X[r, , drop = FALSE]), 0))
  stopifnot(isTRUE(all.equal(ss(X), W + SSB, tolerance = 1e-12)))
  # Plot-weighted mean GD_l = GD_P - 2 SS_B / (N_P N_SNP), computed on f itself.
  f <- molecular_coancestry(X)
  fll <- vapply(seq_len(nLoc), function(l) vapply(seq_len(nLoc), function(j)
    mean(f[g == l, g == j]), 0), numeric(nLoc))   # mean coancestry between locations
  gd_l <- 1 - diag(fll); gd_P <- 1 - mean(f); w <- n / NP
  stopifnot(isTRUE(all.equal(sum(w * gd_l), gd_P - 2 * SSB / (NP * n_snp))))
  # Caballero & Toro (2002) with weights N_i / N_T = n_l / N_P: GD_BS = f_til -
  # f_bar = D_bar (mean Nei distance) = 2 SS_B / (N_P N_SNP), for any loads.
  Dij <- outer(diag(fll), diag(fll), "+") / 2 - fll
  stopifnot(isTRUE(all.equal(sum(w * diag(fll)) - mean(f), 2 * SSB / (NP * n_snp))),
            isTRUE(all.equal(drop(w %*% Dij %*% w), 2 * SSB / (NP * n_snp))))
  # Change of base to p0: the extra term depends on the plan, not the allocation.
  SSB0 <- sum(n * rowSums(sweep(rowsum(X, g) / n, 2, p0)^2))
  stopifnot(isTRUE(all.equal(SSB0, SSB + NP * sum((colMeans(X) - p0)^2))))
  gp <- paste(fam[pix$f[cl[, 1]]], fam[pix$m[cl[, 1]]])
  nu <- function(z) mean(tapply(z, g, function(v) length(unique(v))))
  c(between_pct = 100 * SSB / ss(X), rms_dp = sqrt(SSB / (NP * n_snp)),
    gd_short_pct = 100 * 2 * SSB / (NP * n_snp) / gd_P,
    groups_between_pct = 100 * between(model.matrix(~ gp - 1), g) /
      ss(model.matrix(~ gp - 1)),
    families = (nu(fam[pix$f[cl[, 1]]]) + nu(fam[pix$m[cl[, 1]]])) / (2 * nfam),
    family_pairs = nu(gp) / length(unique(gp)),
    fem_cover = joint_connectivity(M, nF, nM)$fem_cover,
    pev_gca = joint_pev(M, nF, nM, vc, A, A))
}
# Swap the locations of two plots when SS_B of Y falls: loads and k fixed.
# Y has one row per hybrid, as Xh; Y = Xh balances marker frequencies.
freq_balance <- function(M, Y, n_iter = 5000) {
  cl <- which(M == 1L, arr.ind = TRUE)
  S <- rowsum(Y[cl[, 1], , drop = FALSE], cl[, 2]); n <- colSums(M)
  for (it in seq_len(n_iter)) {
    i <- sample.int(nrow(cl), 2); x <- cl[i[1], 1]; y <- cl[i[2], 1]
    a <- cl[i[1], 2]; b <- cl[i[2], 2]
    if (a == b || M[x, b] == 1L || M[y, a] == 1L) next
    d <- Y[y, ] - Y[x, ]
    if (sum((S[a, ] + d)^2 - S[a, ]^2) / n[a] + sum((S[b, ] - d)^2 - S[b, ]^2) / n[b] < 0) {
      S[a, ] <- S[a, ] + d; S[b, ] <- S[b, ] - d
      M[x, c(a, b)] <- c(0L, 1L); M[y, c(b, a)] <- c(0L, 1L)
      cl[i, 2] <- c(b, a)
    }
  }
  M
}
# Family-class indicators Z (one column per female-family x male-family class),
# weighted so that Z and the markers carry the same total SS over the planted
# plots (fixed by the plan and k, whatever the allocation).
Zh <- model.matrix(~ factor(paste(fam[pix$f], fam[pix$m])) - 1)
rP <- rep((pl$parent1 - 1) * nM + pl$parent2, 2)        # planted rows, k = 2
wZ <- sqrt(ss(Xh[rP, ]) / ss(Zh[rP, ]))
set.seed(32)
fr_a <- replicate(5, {
  Mc <- joint_alloc(pl, nF, nM, nLoc, k = 2, strategy = "coverage")
  stopifnot(sum(Mc) == 2 * nrow(pl))                 # N_P = n_c k, used as NP below
  sapply(list(random = joint_alloc(pl, nF, nM, nLoc, k = 2, strategy = "random"),
              coverage = Mc, freq_balanced = freq_balance(Mc, Xh),
              freq_family_balanced = freq_balance(Mc, cbind(Xh, wZ * Zh))),
         freq_terms)
})
fr <- data.frame(strategy = dimnames(fr_a)[[2]], t(apply(fr_a, 1:2, mean)), row.names = NULL)
knitr::kable(fmt(apply(fr_a, 1:2, mean), 4))   # = t(fr): metrics as rows

#' 
## -----------------------------------------------------------------------------
#| include: false
fr_sd  <- apply(fr_a, 1:2, sd)
NP     <- 2 * nrow(pl)
d_rand <- 100 * (nLoc - 1) / (NP - 1)   # E[SS_B] share, random partition into L groups
n_cls  <- length(unique(paste(fam[pl$parent1], fam[pl$parent2])))
cls_ceiling <- min(1, NP / nLoc / n_cls)
fz <- fr[fr$strategy == "freq_family_balanced", ]; fb <- fr[fr$strategy == "freq_balanced", ]
# On the circulant plan every line is used equally: pbar == p0, drift term 0.
stopifnot(isTRUE(all.equal(colMeans(Xh[(pl$parent1 - 1) * nM + pl$parent2, ]), p0)))
# The change of base with power: a random sparse plan uses lines unequally.
set.seed(33)
pl_r <- design_random_sparse(nF, nM, c = 4)
M_r  <- joint_alloc(pl_r, nF, nM, nLoc, k = 2, strategy = "random")
fr_r <- freq_terms(M_r)            # asserts SS_B0 == SS_B + N_P ||pbar - p0||^2
cl_r <- which(M_r == 1L, arr.ind = TRUE); X_r <- Xh[cl_r[, 1], ]
dp_r <- colMeans(X_r) - p0
drift_r <- nrow(X_r) * sum(dp_r^2)                 # the plan's term, > 0 here
drift_pct <- 100 * drift_r / (drift_r + between(X_r, cl_r[, 2]))
F_drift_r <- mean(dp_r^2 / (p0 * (1 - p0)))        # @sec-era-step2, planted set
gd_loss <- 2 * p0 * (1 - p0) - 2 * (p0 + dp_r) * (1 - p0 - dp_r)
stopifnot(isTRUE(all.equal(gd_loss, -2 * dp_r * (1 - 2 * p0 - dp_r))))
use_r <- range(tabulate(pl_r$parent1, nF), tabulate(pl_r$parent2, nM))

#' 
#' Result. Over five allocations of the same plan, the between-location share of
#' the marker sum of squares is
#' `r sprintf("%.2f", fr$between_pct[1])` % (SD `r sprintf("%.2f", fr_sd["between_pct", 1])`)
#' under random placement, `r sprintf("%.2f", fr$between_pct[2])` %
#' (SD `r sprintf("%.2f", fr_sd["between_pct", 2])`) under the coverage rule,
#' `r sprintf("%.2f", fr$between_pct[3])` %
#' (SD `r sprintf("%.2f", fr_sd["between_pct", 3])`) after the exchange search on
#' markers and `r sprintf("%.2f", fz$between_pct)` % after the search on markers
#' and family classes ($w =$ `r sprintf("%.2f", wZ)`);
#' a random partition of the same plots into eight locations,
#' ignoring that the copies of a cross must be apart, gives $(L-1)/(N_P-1) =$
#' `r sprintf("%.2f", d_rand)` % in expectation. The mean location falls short of
#' $GD_P$ by `r sprintf("%.2f", fr$gd_short_pct[1])` %,
#' `r sprintf("%.2f", fr$gd_short_pct[2])` %,
#' `r sprintf("%.2f", fr$gd_short_pct[3])` % and
#' `r sprintf("%.2f", fz$gd_short_pct)` %. The share of each pool's parent
#' families present per location is `r sprintf("%.3f", min(fr$families))` to
#' `r sprintf("%.3f", max(fr$families))` under every strategy.
#' Female-family x male-family classes are present at
#' `r sprintf("%.2f", min(fr$family_pairs[1:3]))` to
#' `r sprintf("%.2f", max(fr$family_pairs[1:3]))` per location under the first
#' three strategies, with a between-location share (`groups_between_pct`) of
#' `r sprintf("%.1f", min(fr$groups_between_pct[1:3]))` to
#' `r sprintf("%.1f", max(fr$groups_between_pct[1:3]))` %, and at
#' `r sprintf("%.2f", fz$family_pairs)`, share
#' `r sprintf("%.1f", fz$groups_between_pct)` %, under the fourth, against a
#' ceiling of `r sprintf("%.2f", cls_ceiling)` (`r NP / nLoc` plots per location
#' for `r n_cls` classes). Female coverage is `r sprintf("%.3f", fr$fem_cover[2])`
#' under the coverage rule and `r sprintf("%.3f", fz$fem_cover)` under the fourth
#' strategy; mean PEV of GCA is `r sprintf("%.3f", fr$pev_gca[1])`,
#' `r sprintf("%.3f", fr$pev_gca[2])`, `r sprintf("%.3f", fr$pev_gca[3])` and
#' `r sprintf("%.3f", fz$pev_gca)`. On a random sparse plan with the
#' same mean of four crosses per line, whose lines enter `r use_r[1]` to
#' `r use_r[2]` crosses, the drift term $N_P \lVert \bar{\mathbf p} - \mathbf
#' p_0 \rVert^2$ is `r sprintf("%.1f", drift_pct)` % of the
#' $\mathbf p_0$-centred sum, $F_{drift}$ of the planted set is
#' `r sprintf("%.4f", F_drift_r)`, the change of base holds, and the planted set's
#' gene diversity is above that of $\mathbf p_0$ at
#' `r sprintf("%.0f", 100 * mean(gd_loss < 0))` % of markers and below it at the
#' rest.
#' 
#' Interpretation. Balancing parents per location balances their alleles: the
#' coverage rule removes most of the frequency imbalance, and the marker search a
#' further `r sprintf("%.0f", 100 * (1 - fr$between_pct[3] / fr$between_pct[2]))` %
#' of what remains, at no cost in PEV of GCA here. Marker balance harmonises allele
#' frequencies but not subgroup shares: under it the family classes stay at the
#' level of random placement. Putting the class indicators into the criterion
#' raises class presence from `r sprintf("%.2f", fr$family_pairs[2])` at its
#' coverage start to `r sprintf("%.2f", fz$family_pairs)`, close to the
#' `r sprintf("%.2f", cls_ceiling)` ceiling, and pays for it in the marker term
#' (`r sprintf("%.2f", fz$between_pct)` % against
#' `r sprintf("%.2f", fb$between_pct)` % for the marker-only search), in female
#' coverage and a little in PEV -- a trade-off set by $w$, which was fixed by the
#' equal-sum-of-squares rule, not tuned. Family presence barely separates the
#' strategies, because half-sib families reach nearly every location under any of
#' them. The limits, which hold wherever this section is used later: the search is
#' first-improvement over 5,000 random pair swaps with no convergence test, so its
#' rows bound what 5,000 proposals buy, not the minimum of $SS_B$; one plan at one
#' scale was examined; and no accuracy was computed, so whether a smaller $SS_B$
#' on either block improves prediction, or protects subgroup contrasts against a
#' subgroup x location interaction, is untested (@sec-joint-open).
#' 
#' The share needs no package function. For a 0/1 plan `M` (one row per hybrid,
#' one column per location, as `joint_alloc()` returns) and a hybrid marker matrix
#' `X` in the same row order it is three lines of base R; with `X` replaced by 0/1
#' subgroup indicators it gives `groups_between_pct`. On the random sparse plan
#' above, checked against the chunk's own `between()`:
#' 
## -----------------------------------------------------------------------------
#| code-fold: false
M <- M_r; X <- Xh
cl <- which(M == 1L, arr.ind = TRUE); XP <- X[cl[, 1], , drop = FALSE]; g <- cl[, 2]
SSB <- sum(table(g) * rowSums(sweep(rowsum(XP, g) / c(table(g)), 2, colMeans(XP))^2))
100 * SSB / sum(sweep(XP, 2, colMeans(XP))^2)   # between-location share, %
stopifnot(isTRUE(all.equal(SSB, between(XP, g))))

#' 
#' ## What the simulation finds {#sec-joint-results}
#' 
#' The sweep crosses six configurations that all spend 160 plots (the tester design
#' 152) -- circulant plans with 8, 4 and 2 crosses per line at 1, 2 and 4
#' locations per cross, random sparse plans with 8 and 4, and a two-tester design
#' at two locations -- with the allocation strategies, two plot heritabilities
#' and two SCA levels (`sparse_vc()`: SCA a quarter of, or equal to, a GCA
#' variance; genotype x location half of each main effect, so a genetic
#' correlation of 2/3 between locations). Plot $h^2$ is
#' $\sigma^2_G/(\sigma^2_G + \sigma^2_{GE} + \sigma^2_e)$ with the $\sigma^2_e$ of
#' @sec-sparse (@sec-notation); it is not the single-plant $h^2$ of @sec-mating, whose
#' error absorbs the interaction with location (@sec-sparse-results). Pools are 20 x 20 in half-sib families
#' of four; eight locations; 30 replicates per cell (@fig-joint-budget).
#' 
#' Comparisons between strategies are paired; those between configurations are
#' not. Within one configuration and scenario each replicate draws one plan,
#' `random` and `coverage` allocate it, and both are simulated from the same seed,
#' so they share the true genetic values (`sparse_simulate()` draws every effect
#' before it looks at the allocation). Each configuration draws its own seeds, so
#' the budget-split comparisons of result 1 are between independent cells, with
#' both cells' standard errors combined. The exchange search is too slow to repeat
#' per replicate: per cell one plan gets a coverage allocation (`start`) and a
#' search from it, and those two fixed designs are simulated in every replicate
#' with the same seed, pairing `optimised` with its own start.
#' 
#' **The evidence bar.** A difference is *detected* past two standard errors of
#' the difference. @sec-mating calls a difference resolved only past three; a
#' quantity between two and three is flagged where it appears. The "resolved" of
#' @sec-sparse is a different bar, survival of a Bonferroni correction over its family of
#' tests; where this chapter cites it, it says so.
#' 
#' ### 1. The budget split: crosses against locations {#sec-joint-split}
#' 
## -----------------------------------------------------------------------------
#| label: fig-joint-budget
#| fig-width: 6.5
#| fig-height: 6.5
#| fig-cap: "Accuracy (correlation between predicted and true genetic value) over all 400 possible hybrids at a budget of 160 plots (tester design 152), by configuration (plan, crosses per line $c$, locations per cross) and allocation strategy; one panel per plot heritability $h^2$ and SCA level. Points are cell means over 30 replicates, error bars span plus or minus two standard errors. `optimised` is one fixed design per cell. 20 x 20 pools in half-sib families of four, eight locations, known variance components; in-repo sweep (`regenerate.R joint`)."
#| fig-alt: "Accuracy over all hybrids at a fixed plot budget, by crossing plan, locations per cross and allocation strategy"
lev <- c("circulant c=8, 1 loc", "circulant c=4, 2 loc", "circulant c=2, 4 loc",
         "random c=8, 1 loc", "random c=4, 2 loc", "tester k=2, 2 loc")
op <- par(mfrow = c(2, 2), mar = c(7.5, 4, 2, 0.5), mgp = c(2.4, 0.7, 0))
for (sc in c("low", "high")) for (h in c(0.2, 0.4)) {
  d <- js[js$sca == sc & js$h2_plot == h, ]
  plot(NA, xlim = c(0.5, length(lev) + 0.5),
       ylim = range(js$acc_all - 2 * js$acc_all_se, js$acc_all + 2 * js$acc_all_se),
       xaxt = "n", xlab = "", ylab = "Accuracy, all hybrids",
       main = bquote(italic(h)^2 == .(h) * ", " * .(sc) ~ "SCA"), cex.main = 0.95,
       font.main = 1)
  axis(1, at = seq_along(lev), labels = lev, las = 2, cex.axis = 0.75)
  title(xlab = "Configuration", line = 6.3)
  for (j in seq_along(strat_col)) {
    e <- d[d$strategy == names(strat_col)[j], ]
    x <- match(e$label, lev) + (j - 2) * 0.2
    arrows(x, e$acc_all - 2 * e$acc_all_se, x, e$acc_all + 2 * e$acc_all_se,
           angle = 90, code = 3, length = 0.02, col = strat_col[j])
    points(x, e$acc_all, pch = 19, col = strat_col[j])
  }
  if (sc == "high" && h == 0.2)
    legend("topright", legend = names(strat_col), col = strat_col, pch = 19,
           bty = "n", cex = 0.8)
}
par(op)

#' 
## -----------------------------------------------------------------------------
#| include: false
z84 <- mapply(zc, 8, 4, c(0.2, 0.4, 0.2, 0.4), c("low", "low", "high", "high"))
z42 <- mapply(zc, 4, 2, c(0.2, 0.4, 0.2, 0.4), c("low", "low", "high", "high"))
tst <- js[js$plan == "tester" & js$strategy == "coverage", ]
zs <- c(z84, z42)
scen <- sprintf("$h^2 = %.1f$, %s SCA", c(0.2, 0.4, 0.2, 0.4), c("low", "low", "high", "high"))
step_lab <- c(paste("160 versus 80 at", scen), paste("80 versus 40 at", scen))
# tester (k = 2) against circulant c = 4 (k = 2), same scenario and strategy
c4 <- js[js$plan == "circulant" & js$c == 4, ]
tt <- merge(js[js$plan == "tester", ], c4, by = c("h2_plot", "sca", "strategy"))
tst_below <- all(tt$acc_all.x < tt$acc_all.y)
zt <- with(tt, (acc_all.y - acc_all.x) / sqrt(acc_all_se.x^2 + acc_all_se.y^2))

#' 
#' @fig-joint-budget reads left to right along the budget identity (@eq-joint-budget). Within the
#' circulant family, with the coverage allocation, 160 crosses at one location
#' each reach `r r3(cv(8, 0.4, "low"))` at $h^2 = 0.4$ and low SCA, 80 crosses
#' at two locations `r r3(cv(4, 0.4, "low"))`, and 40 at four
#' `r r3(cv(2, 0.4, "low"))`. With high SCA the point estimates are
#' `r r3(cv(8, 0.4, "high"))`, `r r3(cv(4, 0.4, "high"))`,
#' `r r3(cv(2, 0.4, "high"))`, larger steps at this $h^2$; that is not a detected
#' dependence on the SCA variance: the difference between the 160-against-40 gaps
#' has z = `r sprintf("%.2f", dd160["dd", "0.4"] / dd160["se", "0.4"])` here and
#' `r sprintf("%.2f", dd160["dd", "0.2"] / dd160["se", "0.2"])` at $h^2 = 0.2$, where the
#' 80-against-40 step is smaller with high SCA
#' (`r sprintf("%.3f", dd80["hi"])` against `r sprintf("%.3f", dd80["lo"])`). The order holds in all four
#' scenarios, unevenly: the step from 80 to 160 crosses is
#' `r sprintf("%.1f", min(z84))` to `r sprintf("%.1f", max(z84))` standard errors
#' of the difference, the step from 40 to 80
#' `r sprintf("%.1f", min(z42))` to `r sprintf("%.1f", max(z42))`.
#' Of the `r length(zs)` steps, `r sum(zs < 2)` --
#' `r paste(step_lab[zs < 2], collapse = "; ")` -- are under two standard errors,
#' and `r paste(sprintf("%s, at %.2f,", step_lab[zs >= 2 & zs < 3], zs[zs >= 2 & zs < 3]), collapse = " and ")`
#' `r if (sum(zs >= 2 & zs < 3) == 1) "is" else "are"` under @sec-mating's three;
#' only their direction agrees with the rest. The two-tester design, with
#' `r tst$n_crosses[1]` crosses at two locations, sits below the circulant plan
#' with `r unique(c4$n_crosses)` crosses at two locations in
#' `r if (tst_below) "every scenario and strategy" else "not every scenario"`, at
#' nearly the same budget (`r tst$n_plots[1]` against `r unique(c4$n_plots)`
#' plots). The `r length(zt)` pairs (four scenarios, four strategies) are unpaired
#' and differ by `r sprintf("%.1f", min(zt))` to `r sprintf("%.1f", max(zt))` standard
#' errors of the difference, all in the same direction. The plans differ in more
#' than the testers (`r tst$n_crosses[1]` against `r unique(c4$n_crosses)` crosses, and
#' the line structure), so no causal reading to the tester structure is made. @sec-mating compared the two families in
#' another regime (unrelated lines, 200 x 200 pools, no relationship matrix, one
#' location, accuracy of line GCA), and conditions its result on the crosses per line,
#' the layout and the estimator; the direction here agrees, which is all that is claimed.
#' 
#' For the crosses that were made the comparison reverses (@tbl-joint-made).
#' Forty crosses at four locations estimate *those* crosses at
#' `r r3(cv(2, 0.4, "low", "acc_made"))`, against
#' `r r3(cv(8, 0.4, "low", "acc_made"))` for 160 crosses at one location
#' ($h^2 = 0.4$, low SCA; z = `r sprintf("%.2f", zm[2])`, under @sec-mating's
#' three). A gain from averaging each made cross over four locations rather than one
#' fits this, but the contrast does not test it: the crosses and the locations per
#' cross change together, and the made crosses are different subsets of the 400
#' hybrids at each split (160, 80 and 40), so these correlations are not on one
#' estimand. Across
#' scenarios this difference is `r sprintf("%.1f", min(zm))` to
#' `r sprintf("%.1f", max(zm))` standard errors; the smallest,
#' `r sprintf("%.1f", zm[1])` at $h^2 = 0.2$ and low SCA, is not resolved. Nor is
#' the reversal visibly monotone: at $h^2 = 0.2$ and high SCA, 80 crosses at two
#' locations reach `r r3(cv(4, 0.2, "high", "acc_made"))` against
#' `r r3(cv(8, 0.2, "high", "acc_made"))` for 160 at one
#' (z = `r sprintf("%.2f", zc(4, 8, 0.2, "high", "acc_made"))`, not resolved). A
#' programme that picks parents on GCA, or will choose among all possible single
#' crosses with a prediction model, should spend the budget on distinct crosses.
#' One that will advance only crosses it has made estimates them better from more
#' locations, but then chooses among 40 candidates instead of 160, and the
#' response to selection depends on that intensity as well as on accuracy, which
#' this chapter does not model.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-made
#| tbl-cap: "The circulant trade-off at 160 plots, coverage allocation: accuracy over all hybrids, over the crosses made, and over those not made, with standard errors of the cell means. Accuracy is the correlation between predicted and true genetic value; 20 x 20 pools, eight locations, known components, 30 replicates per cell; in-repo sweep."
tb <- cc[order(cc$sca, cc$h2_plot, -cc$c), ]
tb$crosses <- tb$c * 20
knitr::kable(fmt(tb[, c("sca", "h2_plot", "crosses", "k", "acc_all", "acc_all_se",
                        "acc_made", "acc_made_se", "acc_unmade")], 3),
             row.names = FALSE,
             col.names = c("SCA", "Plot $h^2$", "Crosses", "Loc./cross", "All", "SE",
                           "Made", "SE", "Not made"))

#' 
#' This does not contradict result 2 of @sec-sparse-results, which varied
#' something else: there $k = 2$, one plot per cell and the planted 80 % of the
#' factorial were held fixed and the trial was widened from 2 to 10 locations, so
#' the plots per hybrid stayed the same and only the environments sampled grew.
#' Here $L = 8$ is fixed and $k$ rises, so each location added per cross is one
#' more plot for that cross, paid for with a cross. @endelman2014 is the
#' line-breeding analogue of the first operation (entries and plots fixed, spread
#' over more locations). Widening the trial at fixed plots per entry raised
#' accuracy in both; adding locations per cross at a fixed budget lowered
#' all-hybrid accuracy here. That was measured at one genetic correlation between
#' locations, 2/3; a lower one makes each location say less about the others and
#' would be expected to move the optimum toward more locations per cross, which
#' this sweep did not test.
#' 
#' ### 2. Allocation strategy, with the plan fixed {#sec-joint-strategy}
#' 
## -----------------------------------------------------------------------------
#| include: false
pc_all  <- pooled("coverage - random")
pc_plan <- pooled("coverage - random", by = "plan")
po_all  <- pooled("optimised - start")
cov_r <- mean(js$fem_cover[js$strategy == "random" & js$plan != "tester"])
cov_c <- mean(js$fem_cover[js$strategy == "coverage" & js$plan != "tester"])
cov_t <- c(mean(js$fem_cover[js$strategy == "random" & js$plan == "tester"]),
           mean(js$fem_cover[js$strategy == "coverage" & js$plan == "tester"]))
# Female coverage under the tester design cannot pass (18 * 4/8 + 2) / 20.
stopifnot(all(js$fem_cover[js$plan == "tester"] <= (18 * 4 / 8 + 2) / 20 + 1e-12))
cell_z <- with(jc[jc$contrast == "coverage - random" & jc$metric == "acc_all", ], diff / se)

#' 
#' With the plan and $k$ fixed, the strategies are close (@fig-joint-budget). The
#' paired contrasts (@tbl-joint-strategy) resolve what the cell means cannot.
#' Coverage (a greedy parent-presence rule, the closest analogue of the `parentage`
#' allocation of @sec-sparse and not the same rule, as the check below shows) does what it is
#' built to do: in the factorial plans the share of
#' females present per location rises from `r r3(cov_r)` under random placement
#' to `r r3(cov_c)`. Paired against random placement of the same plan, the
#' accuracy difference over all hybrids, averaged over the `r pc_all$cells` cells, is
#' `r sprintf("%+.4f", pc_all$diff)` $\pm$ `r sprintf("%.4f", pc_all$se)`
#' (z = `r sprintf("%.1f", pc_all$diff / pc_all$se)`; `r pc_all$positive` of
#' `r pc_all$cells` cells positive). That is below the two-standard-error bar, so the gain is
#' **not detected** overall. Within the random sparse plans alone it
#' is `r sprintf("%+.4f", pc_plan$diff[pc_plan$group == "random"])` $\pm$
#' `r sprintf("%.4f", pc_plan$se[pc_plan$group == "random"])`
#' (z = `r sprintf("%.2f", with(pc_plan[pc_plan$group == "random", ], diff / se))`,
#' past two standard errors but not @sec-mating's three), one of three families
#' tested, with no correction for that. Only `r sum(abs(cell_z) > 2)` of the `r length(cell_z)`
#' cells differ by more than two standard errors on their own (z =
#' `r paste(sprintf("%.2f", sort(cell_z[abs(cell_z) > 2])), collapse = " and ")`,
#' all under three), about what chance gives.
#' The tester design is the exception in the other direction:
#' there coverage moves the share of females present per location only from
#' `r r3(cov_t[1])` to `r r3(cov_t[2])`, within
#' `r sprintf("%.3f", (18 * 4 / 8 + 2) / 20 - cov_t[2])` of the ceiling: a non-tester female
#' has two crosses, so at two locations per cross it reaches at most four of the
#' eight locations, and with the two female testers present everywhere the mean is
#' at most $(18 \times 4/8 + 2)/20 =$ `r sprintf("%.2f", (18 * 4 / 8 + 2) / 20)`.
#' Over the `r pc_plan$cells[pc_plan$group == "tester"]` tester cells the paired difference is
#' `r sprintf("%+.3f", pc_plan$diff[pc_plan$group == "tester"])` $\pm$
#' `r sprintf("%.3f", pc_plan$se[pc_plan$group == "tester"])`, not detected.
#' 
## -----------------------------------------------------------------------------
#| label: joint-parentage
# Complete 20 x 20 factorial, 8 locations, k = 2: coverage against parentage.
full <- data.frame(parent1 = rep(1:20, each = 20), parent2 = rep(1:20, 20))
pcmp <- t(vapply(1:20, function(s) {
  set.seed(s); Mp <- sparse_alloc(20, 20, 8, k = 2, strategy = "parentage")
  set.seed(s); Mc <- joint_alloc(full, 20, 20, 8, k = 2, strategy = "coverage")
  cp <- sparse_connectivity(Mp, 20, 20); cc <- joint_connectivity(Mc, 20, 20)
  c(same = all(Mc == Mp), disc_p = cp$frac_disconn, disc_c = cc$frac_disconn,
    conc_p = cp$conc_hmean, conc_c = cc$conc_hmean,
    cover = min(cp$fem_cover, cp$male_cover, cc$fem_cover, cc$male_cover),
    load_range = max(diff(range(colSums(Mp))), diff(range(colSums(Mc)))))
}, numeric(7)))
stopifnot(all(pcmp[, "same"] == 0), all(pcmp[, "cover"] == 1), all(pcmp[, "load_range"] == 0),
          all(pcmp[, "disc_c"] == 0), all(abs(pcmp[, "disc_p"] - 8 / 28) < 1e-9),
          20 * choose(2, 2) < choose(8, 2))      # n_M groups x one pair each < pairs

#' 
#' **What `coverage` is, and is not.** It places the crosses one at a time in random
#' order, each in the $k$ locations where its female and male are still absent, ties
#' broken by the lightest load, and aims at a cap of $\lceil n_c k / L \rceil$ plots
#' per location. It has no term for the hybrids two locations share. @sec-sparse's
#' `parentage` cuts the complete factorial into $n_M$ cyclic groups and optimises the
#' concurrence between locations. On the complete 20 x 20 factorial at eight locations
#' and $k = 2$ (seeds 1 to 20) the two allocations differ in `r sum(pcmp[, "same"] == 0)`
#' of 20 draws; both give female and male coverage 1 and equal loads, but the fraction
#' of location pairs sharing no hybrid is `r sprintf("%.3f", mean(pcmp[, "disc_c"]))`
#' under `coverage` and `r sprintf("%.3f", mean(pcmp[, "disc_p"]))` under `parentage` in
#' all 20 draws, and the harmonic-mean concurrence is
#' `r sprintf("%.1f", mean(pcmp[, "conc_c"]))` against
#' `r sprintf("%.0f", mean(pcmp[, "conc_p"]))`. This is structural: each of the
#' $n_M = 20$ groups is planted at $k = 2$ locations and so links one pair, and 20
#' groups link at most 20 of the $\binom{8}{2} = 28$ pairs. The two agree on parent
#' coverage and differ on shared hybrids, which is the distinction result 4 of
#' @sec-sparse-results leaves open; the contrast of this section therefore varies
#' both at once (@sec-joint-connects).
#' 
#' The cap itself is not guaranteed. When fewer than $k$ locations are below the cap
#' the rule still takes the $k$ best, so a location can end one plot above it.
#' @tbl-joint-cap counts the draws, with the sweep's configurations and plan draws, over seeds 1
#' to 100 and 101 to 200, with the maximum excess in plots. The sweep above
#' probably contains such draws (an inference: the per-replicate allocations are not
#' stored, and at the rates of @tbl-joint-cap for circulant $c = 2$, $k = 4$ it
#' would be near certain that some are); their effect, one extra plot at one location, was not separated
#' from the rest.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-cap
#| tbl-cap: "Draws, out of 100, in which the `coverage` rule left a location above $\\lceil n_c k / L \\rceil$ plots, by sweep configuration (20 x 20 pools, eight locations); two blocks of seeds, plan drawn from the seed. Maximum excess over the cap in plots. Live."
cap_cfg <- data.frame(plan = c("circulant", "circulant", "circulant", "random", "random", "tester"),
                      c = c(8, 4, 2, 8, 4, 2), k = c(1, 2, 4, 1, 2, 2))
cap_exc <- function(i, s) {
  set.seed(s)
  pl <- switch(cap_cfg$plan[i], circulant = design_circulant(20, 20, cap_cfg$c[i]),
               random = design_random_sparse(20, 20, cap_cfg$c[i]),
               tester = design_tester(20, 20, cap_cfg$c[i]))
  M <- joint_alloc(pl, 20, 20, 8, cap_cfg$k[i], "coverage")
  max(colSums(M)) - ceiling(nrow(pl) * cap_cfg$k[i] / 8)
}
exc <- vapply(seq_len(6), function(i) vapply(1:200, function(s) cap_exc(i, s), 0), numeric(200))
tc <- data.frame(config = paste0(cap_cfg$plan, " c=", cap_cfg$c, ", k=", cap_cfg$k),
                 s1_100 = colSums(exc[1:100, ] > 0), s101_200 = colSums(exc[101:200, ] > 0),
                 max_excess = apply(exc, 2, max))
knitr::kable(tc, row.names = FALSE,
             col.names = c("Configuration", "Seeds 1-100", "Seeds 101-200", "Max excess"))

#' 
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-strategy
#| tbl-cap: "Paired contrasts in accuracy over all hybrids, pooled over the four variance scenarios within each plan family (and over everything in the last row of each block). Mean difference is the mean paired difference in correlation, SE its standard error, Positive cells the number of cells with a positive difference; 30 paired replicates per cell, in-repo sweep. The tester rows rest on four cells, one plan configuration in four scenarios."
st <- rbind(cbind(contrast = "coverage - random",
                  rbind(pc_plan, pc_all)),
            cbind(contrast = "optimised - start",
                  rbind(pooled("optimised - start", by = "plan"), po_all)))
knitr::kable(fmt(st, 4), row.names = FALSE,
             col.names = c("Contrast", "Plan family", "Cells", "Mean difference", "SE",
                           "Positive cells"))

#' 
#' The pooled contrast is not detected and one family of three passes two
#' standard errors. The direction agrees with the finding of @sec-sparse that a
#' structured layout's advantage over random allocation is small and not resolved
#' after multiplicity correction (the larger difference at $k \le 2$ there is an
#' exploratory subset). It is not a replication: `coverage` is not that chapter's
#' `parentage` layout, and its bar (Bonferroni) is not the two standard errors used
#' here. It sits with the
#' mixed record of incomplete-block allocation (@montesinoslopez2022ibd and
#' @montesinoslopez2024 better than random, @montesinoslopez2023 close). When every
#' line appears in several crosses spread over eight locations, random placement
#' already puts most parents in most locations; whatever coverage adds -- about
#' `r sprintf("%+.3f", pc_all$diff)` correlation points overall on the point estimate,
#' at most `r sprintf("%+.3f", max(pc_plan$diff))` within a plan family -- is
#' small next to the budget split.
#' 
#' ### 3. What the criterion can and cannot see {#sec-joint-criterion}
#' 
## -----------------------------------------------------------------------------
#| label: fig-joint-pev
#| fig-width: 6.5
#| fig-height: 4.3
#| fig-cap: "Mean PEV of GCA, computed from the design before planting, against realised accuracy (correlation between predicted and true genetic value) over all 400 hybrids. One point per configuration x allocation strategy x variance scenario, each the mean of 30 replicates; colour is the strategy. 20 x 20 pools, eight locations, 160 plots (tester design 152), known variance components; in-repo sweep (`regenerate.R joint`)."
#| fig-alt: "Mean prediction error variance of GCA against realised accuracy, one point per design cell"
jp <- js[js$strategy %in% names(strat_col), ]
op <- par(mar = c(4.2, 4.2, 1, 1))
plot(jp$pev_gca, jp$acc_all, pch = 19, col = strat_col[jp$strategy],
     xlab = "Mean PEV of GCA (before planting)", ylab = "Accuracy, all hybrids")
legend("topright", legend = names(strat_col), col = strat_col, pch = 19, bty = "n", cex = 0.8)
par(op)
r_pev <- cor(jp$pev_gca, jp$acc_all)
# Rank agreement between PEV and accuracy over the six configurations, per scenario.
cvr <- js[js$strategy == "coverage", ]
rho <- sapply(split(cvr, paste(cvr$h2_plot, cvr$sca)),
              function(d) cor(d$pev_gca, d$acc_all, method = "spearman"))
rho_made <- sapply(split(cvr, paste(cvr$h2_plot, cvr$sca)),
                   function(d) cor(d$pev_gca, d$acc_made, method = "spearman"))
# Exact two-sided permutation p of Spearman's rho at n = 6 (all 720 orders).
stopifnot(all(table(paste(cvr$h2_plot, cvr$sca)) == 6),
          !anyDuplicated(paste(cvr$h2_plot, cvr$sca, cvr$pev_gca)))
pm <- as.matrix(expand.grid(rep(list(seq_len(6)), 6)))
pm <- pm[apply(pm, 1, anyDuplicated) == 0, ]
rho0 <- 1 - 6 * rowSums((pm - col(pm))^2) / (6 * (6^2 - 1))
p_rho <- function(r) mean(abs(rho0) >= abs(r) - 1e-9)
rho_crit <- min(abs(rho0)[vapply(abs(rho0), p_rho, 0) <= 0.05])
p_all <- vapply(rho, p_rho, 0); p_made <- vapply(rho_made, p_rho, 0)
g300 <- median(1 - jo$pev_300 / jo$pev_start)
g600 <- median(1 - jo$pev_600 / jo$pev_start)
spread <- sapply(split(jp, paste(jp$label, jp$h2_plot, jp$sca)),
                 function(d) diff(range(d$pev_gca)) / min(d$pev_gca))
second <- (jo$pev_300 - jo$pev_600) / (jo$pev_start - jo$pev_300)
pot <- pooled("optimised - start", by = "plan")
pot <- pot[pot$group == "tester", ]
spread_circ <- spread[startsWith(names(spread), "circulant")]
# Cost of one allocation and of one PEV evaluation at the sweep's scale, this machine.
tm <- local({
  set.seed(1); pl <- design_circulant(20, 20, 4); A <- relmat_halfsib(20, 5)
  M <- joint_alloc(pl, 20, 20, 8, 2, "coverage")
  c(cov = 1000 * system.time(for (i in 1:20) joint_alloc(pl, 20, 20, 8, 2, "coverage"))[["elapsed"]] / 20,
    pev = 1000 * system.time(for (i in 1:3) joint_pev(M, 20, 20, sparse_vc(0.3), A, A))[["elapsed"]] / 3)
})

#' 
#' Across all cells the mean PEV of GCA correlates with accuracy over all hybrids
#' at `r sprintf("%.2f", r_pev)` (@fig-joint-pev; lower PEV, higher accuracy).
#' Almost all of that comes from the plan and the scenario: the clusters are
#' configurations, and within a cluster the strategies differ by
#' `r sprintf("%.1f", 100 * min(spread))` to `r sprintf("%.1f", 100 * max(spread))` %
#' in PEV (median `r sprintf("%.1f", 100 * median(spread))` %). In the circulant clusters
#' the plan is the same for every strategy and the spread is the strategy alone
#' (`r sprintf("%.1f", 100 * min(spread_circ))` to `r sprintf("%.1f", 100 * max(spread_circ))` %);
#' in the random sparse and tester clusters the `optimised` row is one plan against the means
#' over 30 plans for `random` and `coverage`, so plan-to-plan variation is mixed in.
#' Over the six configurations of one scenario, the rank correlation between PEV
#' and all-hybrid accuracy is `r sprintf("%.2f", min(rho))` to
#' `r sprintf("%.2f", max(rho))` (exact permutation p `r sprintf("%.3f", min(p_all))`
#' to `r sprintf("%.3f", max(p_all))`; at $n = 6$ a two-sided $p \le 0.05$ needs
#' $|\rho| \ge$ `r sprintf("%.2f", rho_crit)`). The criterion is therefore a usable screen for
#' *which plan and how many locations per cross* -- it can be computed for every
#' split of a budget in seconds -- but only for that objective. Against accuracy
#' on the crosses that were made its rank correlation is
#' `r sprintf("%.2f", min(rho_made))` to `r sprintf("%.2f", max(rho_made))`,
#' positive (higher PEV, higher made-cross accuracy) in all four scenarios but
#' with p `r sprintf("%.2f", min(p_made))` to `r sprintf("%.2f", max(p_made))`:
#' there is no evidence that the PEV ranking agrees with made-cross accuracy, and
#' weak, non-significant evidence that it runs opposite.
#' 
#' As a guide to fine placement it is weak, and the exchange search shows it from
#' the other side (@tbl-joint-optimiser). From the coverage start, 300 proposals
#' lowered PEV by a median `r sprintf("%.2f %%", 100 * g300)` and 600 by
#' `r sprintf("%.2f %%", 100 * g600)`, at about
#' `r sprintf("%.0f", median(jo$sec_600))` seconds per design against
#' `r sprintf("%.1f", tm["cov"])` ms for the greedy start (one `joint_pev()` call takes
#' `r sprintf("%.0f", tm["pev"])` ms; timings on the machine that rendered this page). Paired against its own start the optimised
#' design changed accuracy by `r sprintf("%+.4f", po_all$diff)` $\pm$
#' `r sprintf("%.4f", po_all$se)` overall. The one family that stands out is the
#' tester design, `r sprintf("%+.3f", pot$diff)` $\pm$ `r sprintf("%.3f", pot$se)`
#' (z = `r sprintf("%.2f", pot$diff / pot$se)`, under @sec-mating's three) with
#' `r pot$positive` of `r pot$cells` cells positive, where the search also found the largest PEV
#' reductions. It is tentative: each cell is one optimised design from one plan,
#' in one of three plan families, with no correction for that. The search, first
#' improvement with no convergence test, had not converged: the second 300
#' proposals added a median `r sprintf("%.0f", 100 * median(second))` % of what
#' the first 300 achieved, and in `r sum(second > 0.65)` of `r nrow(jo)` cells 65 % or more (that cut-off was chosen after the data and
#' is descriptive).
#' These results say what 600 proposals buy, not what a converged placement
#' optimiser would buy. The optimised-block design of the external study behind
#' @sec-sparse showed the same absence of gain on untested hybrids.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-joint-optimiser
#| tbl-cap: "The exchange search on mean PEV of GCA, one design per cell (20 x 20 pools, eight locations, 160 plots, tester design 152): PEV of the coverage start and after 300 and 600 proposals. Seconds are wall time; cells that logged more than 600 s, far outside the rest, are omitted, and the cause of those times was not recorded."
ot <- jo[order(jo$sca, jo$h2_plot, jo$plan, -jo$c), ]
ot$sec_600 <- ifelse(ot$sec_600 > 600, NA, round(ot$sec_600))
knitr::kable(fmt(ot[, c("plan", "c", "k", "h2_plot", "sca", "pev_start", "pev_300",
                        "pev_600", "sec_600")], 4), row.names = FALSE,
             col.names = c("Plan", "$c$", "Loc./cross", "Plot $h^2$", "SCA", "PEV start",
                           "PEV 300", "PEV 600", "Seconds"))

#' 
## -----------------------------------------------------------------------------
#| include: false
# n_comp_cross is a mean over 30 replicates; its excess over 1, times 30, is
# the number of extra components. Strategies sharing a plan share the count.
rc <- js[js$n_comp_cross > 1 & js$strategy == "coverage", ]
stopifnot(all(js$n_comp_loc == 1),
          all(js$n_comp_cross[js$plan != "random" | js$c != 4] == 1))
n_disc <- round(sum((rc$n_comp_cross - 1) * 30))
n_plans <- 30 * sum(js$plan == "random" & js$c == 4 & js$strategy == "coverage")

#' 
#' The component counts were 1 in almost every replicate. The exception is
#' informative: the draw split the factorial into two components in `r n_disc`
#' of the `r n_plans` random sparse plans with 4 crosses per line (in
#' `r nrow(rc)` scenarios, appearing under both strategies that share the plan)
#' -- a defect of the plan
#' that no allocation can repair, visible before a seed is sown. Location
#' connectivity (`n_comp_loc`) was 1 throughout: with several crosses per line
#' over eight locations, locations always shared parents.
#' 
#' ### Limitations of the simulation
#' 
#' - **Known variance components.** The criterion and the BLUP use the true
#'   values; restricted maximum likelihood (REML) on a sparse trial is the weak point of @sec-sparse-results
#'   (result 5).
#' - **A misspecified analysis model**: $(s\ell)$ is absorbed into an i.i.d.
#'   residual, checked for one plan only (@sec-joint-model).
#' - **Exchangeable locations**, genetic correlation 2/3 between every pair.
#'   Mega-environment structure [@gonzalezbarrios2019; @hoefler2026] would favour
#'   allocations that sample each mega-environment, which the coverage rule does
#'   not see.
#' - **Half-sib relationships, one plot per cell**, no markers, spatial trend or
#'   replicated checks in the sweep; the marker term of @sec-joint-freq comes from
#'   a separate live simulation, not scored for accuracy.
#' - **One budget, one scale**: 160 plots, 20 x 20 pools, eight locations.
#' - **Accuracy, not response.** Selection intensity differs between 40 and 160
#'   candidates and is not modelled.
#' 
#' ## Practical recommendations {#sec-joint-recommendations}
#' 
#' ::: {.callout-tip}
#' ## A checklist for a joint crossing and testing plan
#' 
#' 1. **Fix the budget in plots, $B = n_c k r$**, and the locations available.
#' 2. **Decide what will be selected.** Parents on GCA, or any single cross by
#'    prediction: favour distinct crosses (result 1, @sec-joint-split). Only crosses already made:
#'    more locations per cross estimate them better, at a cost in selection
#'    intensity.
#' 3. **Screen candidate splits with the mean PEV of GCA** (`joint_pev()`), using
#'    the previous cycle's relationship matrix and components, for the GCA /
#'    all-hybrid objective only.
#' 4. **Treat one location per cross with caution.** It was best with known
#'    components. REML converged in under half of the cached fits at one location per
#'    hybrid (@sec-sparse-results, result 5); that chapter proposes little information on the
#'    variance components as the reason, a hypothesis it did not test, so two locations per
#'    cross is offered as a precaution, not as a measured floor.
#' 5. **Place crosses with the coverage rule** (`joint_alloc(strategy =
#'    "coverage")`): it costs nothing and raises parent coverage, though its
#'    accuracy gain was not detected (result 2, @sec-joint-strategy). With known subgroups, read the
#'    between-location shares of markers and subgroup indicators before planting,
#'    and balance on the indicators if subgroup shares must be equal; neither
#'    marker nor indicator balancing has been shown to raise accuracy
#'    (@sec-joint-freq, including its limits).
#' 6. **Check `n_comp_cross == 1` and `n_comp_loc == 1`** before planting, and
#'    separately that every location receives plots (an empty location is not
#'    counted by either). A
#'    disconnected plan needs a new plan, not a new allocation. Passing is
#'    necessary, not sufficient: it does not exclude GCA aliased with location
#'    (@sec-joint-criteria).
#' 7. **Reserve exchange optimisation of the placement for tester designs**, as
#'    provisional (result 3, @sec-joint-criterion), and run it well beyond 600 proposals. The evidence
#'    is four cells with one optimised design each, past two standard errors but
#'    not three, and its standard error carries no design-to-design variance.
#' :::
#' 
#' ## Open problems {#sec-joint-open}
#' 
#' - **A joint optimiser over the plan itself.** Here the plan family was
#'   enumerated and only the placement optimised. Searching crosses and locations
#'   in one binary space is the problem @heslot2020 solved for crosses alone.
#' - **A criterion that sees SCA and the selection objective**: one on the target
#'   values of the candidates that will actually be selected among, with
#'   intensity.
#' - **Non-exchangeable environments.** Joining mega-environments
#'   [@gonzalezbarrios2019] or a choice of environments [@rincent2017] to a
#'   crossing plan, and finding the genetic correlation between locations at which
#'   the optimum moves toward more locations per cross.
#' - **Estimated components.** How much of the budget split survives REML, and
#'   whether the PEV screen should use a prior or the previous cycle's estimates
#'   [@lisle2021].
#' - **Seed as a constraint.** A cross planted at $k$ locations needs $k$ plots of
#'   seed; `cross_cost()` (@sec-mating-cost) has not been joined to the
#'   allocation.
#' - **Frequency-balanced allocation and accuracy.** A test of @sec-joint-freq's
#'   criterion [@papenberg2021] needs pools whose subgroups differ in mean, as the
#'   breeding populations of @windhausen2012 did, and in genotype x location; an
#'   analysis model without that interaction; estimated components; a sweep over
#'   $w$; and a paired comparison against the coverage rule. Why the answer should
#'   not be presumed is in @sec-joint-literature.
#' - **Prospective validation.** No trial has been designed jointly sparse from
#'   the start and compared against a conventional plan.
#' 
#' ## Reproducibility and assumptions {#sec-joint-reproduce}
#' 
#' `Rscript book/scripts/regenerate.R joint` writes `joint_core_sweep.csv` (cell
#' means and standard errors), `joint_contrasts.csv` (paired contrasts) and
#' `joint_optimiser.csv` (the exchange-search trace) to `book/data` (no total run
#' time was recorded; the exchange searches of the cells whose times are kept in
#' @tbl-joint-optimiser sum to
#' `r sprintf("%.1f", sum(jo$sec_600[jo$sec_600 <= 600]) / 60)` minutes, a lower bound on
#' the run; a rerun was not compared byte for byte with the tracked files), and keeps the
#' per-replicate results in `report/joint_raw.rds` (gitignored). @tbl-joint-live,
#' @tbl-joint-freq and the misspecification check of @sec-joint-model run at
#' render time and assert their identities. `tests/testthat/test-joint.R` checks
#' that:
#' 
#' - every made cross gets exactly $k$ plots and every unmade cross none;
#' - at $k = 1$, 12 x 12 pools and four locations, the coverage rule keeps location
#'   loads within one plot and gives a higher female coverage than random placement
#'   (female coverage only; neither male coverage nor $k > 1$, where @tbl-joint-cap shows
#'   the cap is exceeded);
#' - the cap excess is at most one plot at $c = 2$, $k = 4$ over seeds 1 to 40 (it
#'   does not assert zero);
#' - `joint_connectivity()` agrees with a literal union-find count of `n_comp_cross`
#'   and `n_comp_loc` on 150 random 8 x 8 allocations at five locations;
#' - `joint_pev()` equals the GCA block of the explicitly inverted coefficient
#'   matrix of `sparse_blup()`;
#' - the optimised allocation never scores worse than its start, whether the start
#'   is implicit or passed in;
#' - `n_comp_cross` is two for NC II blocks at one location, in separate
#'   locations and in shared locations, and equals the bipartite count of
#'   `design_components()`; `n_comp_loc` is two only when the blocks are grown
#'   apart.
#' 
#' The numbers are findings of this configuration, not constants: they move with
#' the budget, the pool sizes, the genetic correlation between locations and the
#' SCA share.
#' 
#' ## Where this connects {#sec-joint-connects}
#' 
#' - @sec-mating chose the crosses with the field fixed and @sec-sparse the field
#'   with the crosses fixed; under one budget the crossing plan is the larger
#'   lever.
#' - The coverage rule is the nearest allocation rule here to the hypothesis of result 4
#'   of @sec-sparse-results -- that parent coverage, not shared hybrids, connects a sparse
#'   trial, which the data there do not decide. Its accuracy gain over random placement was
#'   not detected (z = `r sprintf("%.1f", pc_all$diff / pc_all$se)`), and the contrast moves
#'   parent coverage and shared-hybrid concurrence together at fixed plan, $k$ and loads,
#'   so a non-detection is not a test of that hypothesis.
#' - In plans where a line could go uncrossed, distinct crosses might also keep
#'   more lines in the data. @sec-mating-connects states the next step, that a line
#'   never crossed is one the next cycle may in practice not use, as a hypothesis and not
#'   a result; @sec-cycles has no crossing design and does not test it. The only
#'   quantity measured here is the plan-level drift term of one random sparse plan
#'   (@sec-joint-freq). The circulant comparison of result 1 holds every
#'   line in the data at every split, so it does not measure this effect.
#' - The PEV screen is the mixed-model machinery of @sec-genomic-prediction, read
#'   before planting instead of after harvest.
#' - The frequency term of @sec-joint-freq is the partition of @sec-subdivided
#'   with locations in place of pools.
#' 
#' This closes the Part. The crossing plan and its field decide which hybrids, and
#' which lines, are seen at all. What it hands on is the budget-split result under
#' known components, the two screens (mean PEV of GCA; the component counts, necessary
#' and not sufficient) and the open question of allele frequencies per location. The
#' Evidence and practice part that follows does not use them: it starts from the metrics
#' of @sec-choosing and asks what the applied literature reports, beginning with
#' @sec-plant-literature.
