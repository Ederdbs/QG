#' # Response to selection: the other half of the objective {#sec-response}
#' 
# 02b-response -- standalone script of the chapter 02b-response.qmd
# Book: https://ederdbs.github.io/QG/02b-response.html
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

# Every configuration number quoted in the prose and the captions comes from here.
cfg <- list(seed = 1, fst = 0.15, n_qtl = 300, h2 = 0.5, n_sel = 60,
            n_seeds = 30, n_mc = 4000, seed_mc = 11, seed_gain = 21,
            n_tester = 5,          # pool-B testers in the combining-ability check
            c_prop = 0.5,          # Sigma_G = c_prop * Sigma_P in the proportional case
            k_gap = 2,             # gap rule: |mean gap| < k_gap s.e.
            power = 0.8, level = 0.95,   # power point and interval level of that rule
            k_z = 3,               # covariance term: |z| < k_z
            k_mc = 4)              # Monte Carlo gain: within k_mc s.e.
N_hyb <- book_cfg$n_pool_A * book_cfg$n_pool_B        # complete A x B factorial
cfg_txt <- sprintf("%d + %d lines, %d markers, %d QTL, $h^2 = %g$, Balding-Nichols `fst` = %g",
                   book_cfg$n_pool_A, book_cfg$n_pool_B, book_cfg$m,
                   cfg$n_qtl, cfg$h2, cfg$fst)

# Exact algebraic identities are asserted to a relative deviation of 1e-12. The
# longest sum here, the covariance term, has n_qtl^2 = 9e4 non-zero products;
# with rounding errors of either sign the error grows about as sqrt(n) * eps =
# 300 * 2.2e-16 = 7e-14, 15 times below the tolerance (the worst-case bound
# n * eps = 2e-11 is not what the tolerance rests on).
# Deviation = max |x - y| / max(1, max |y|). The achieved value is printed next
# to each identity.
tol_exact <- 1e-12
n_blk     <- 200      # seeds of the disjoint block, n_seeds + 1 ... n_seeds + n_blk
dev_rel   <- function(x, y) max(abs(x - y)) / max(1, abs(y))

#' 
#' The preceding chapters define what a selection programme spends: coancestry
#' (@sec-coancestry) and its partition over the two heterotic pools
#' (@sec-subdivided), within the programme of @sec-hybrid-programme. They do not
#' derive what selection *buys*, its response. The nearest result there is a
#' variance, and for one case only: @sec-subdivided derives the genic variance of a
#' base population formed by intermating a mixture of sources. This chapter follows
#' @sec-subdivided because that chapter leaves two things to it: it names the
#' component $GD_{BI}$ of gene diversity ($GD$) as the raw material of the next
#' cycle's response without deriving how response depends on it, and it defers the
#' case of A $\times$ B hybrids of two pools that are never intermated.
#' @sec-response-genic carries the second and takes the first only as far as genic
#' variance. What it establishes, for an
#' additive trait over the complete A $\times$ B factorial of the lines, is that
#' the genic variance among the hybrids contains the within-pool part of gene
#' diversity and not the between-pool part; that is the derivation item 3 of the
#' Preface rests on. Genic variance is not response: accuracy, intensity and the
#' covariance between loci stand between them (@eq-response-breeders,
#' @eq-response-ld).
#' 
#' The asymmetry is not cosmetic. @sec-cycles will report a constrained programme
#' overtaking an unconstrained one after several cycles, at a crossover cycle that
#' varies with the simulation seed. The book can report that because it simulated
#' it, not because anything in the preceding chapters predicts it, and this chapter
#' does not predict it either: a reader who wants to know when a crossover arrives
#' in *their* programme still has to re-run the simulation with their own
#' parameters. What this chapter installs are the pieces a prediction would be
#' built from: the equation that turns variance into response, the variance
#' selection acts on, combining ability against a tester pool, what the default
#' equal weighting of traits assumes, and the restricted selection index, which is set beside
#' the book's $\alpha$ constraint at the end of the chapter (as a comparison, not as
#' its proof).
#' 
#' The data come from `simulate_pools()`, the generator that @sec-simulating-crosses
#' sets beside its own `simulate_lines()` and `simulate_data()`: it draws the pool
#' allele frequencies in the same way, under the Balding-Nichols model [@balding1995]
#' with parameter `fst` from ancestral frequencies (they agree with those of
#' `simulate_lines()` to within $10^{-6}$ and not exactly, because `simulate_pools()`
#' clamps them to $[10^{-6}, 1 - 10^{-6}]$), and, at the arguments used here, returns
#' the same homozygous lines `GL` (0/1; asserted in the code that draws the data) and
#' hence the same complete A $\times$ B factorial of hybrids `X` (0/0.5/1),
#' but a different trait. The identity of the lines does not hold at every argument
#' of the two functions (@sec-sim-lines). Its trait has `n_qtl` markers taken at
#' random as quantitative trait loci (QTL) with independent standard-normal effects
#' `beta` (zero elsewhere), and an `index` equal to the standardised true genetic
#' value plus independent normal noise of variance $1/h^2 - 1$, then standardised:
#' before that last step the genetic value has unit variance, so $h^2$ is the share
#' of the index variance it contributes in expectation. @tbl-response-data gives
#' the size of the draw used in the rest of the chapter.
#' 
## -----------------------------------------------------------------------------
#| label: sim
# the chapter on simulating crosses calls the generators with book_cfg's fst and seed
stopifnot(cfg$fst == book_cfg$fst, cfg$seed == book_cfg$seed)
sim <- simulate_pools(n_A = book_cfg$n_pool_A, n_B = book_cfg$n_pool_B,
                      m = book_cfg$m, fst = cfg$fst, n_qtl = cfg$n_qtl,
                      h2 = cfg$h2, seed = cfg$seed)
X  <- sim$X                       # N x m hybrids, 0/0.5/1
stopifnot(nrow(X) == N_hyb)
# the lines are those of simulate_lines() (chapter on simulating crosses) here
stopifnot(identical(2 * sim$GL, simulate_lines(utils::modifyList(
  book_cfg, list(fst = cfg$fst, seed = cfg$seed)))))
gv <- drop(X %*% sim$beta)        # true genetic value, known here by construction
I  <- sim$index                   # what the breeder actually sees

#' 
## -----------------------------------------------------------------------------
#| include: false
cap_data <- sprintf("Size of the simulated data set of this chapter: hybrids of the complete %d $\\times$ %d factorial of pools A and B, markers, and quantitative trait loci (markers with a non-zero effect) of the `simulate_pools()` draw with seed %d (`fst` = %g, $h^2 = %g$). Counts.", book_cfg$n_pool_A, book_cfg$n_pool_B, cfg$seed, cfg$fst, cfg$h2)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-response-data
#| tbl-cap: !expr cap_data
data.frame(quantity = c("hybrids", "markers", "QTL (markers with non-zero effect)"),
           count = c(nrow(X), ncol(X), sum(sim$beta != 0)))

#' 
#' ## The breeder's equation, and how well it does here
#' 
#' Response to one round of truncation selection is
#' 
#' $$R \;=\; i \, r \, \sigma_A$$ {#eq-response-breeders}
#' 
#' with $i$ the selection intensity (in its normal-theory form a function of the
#' selected fraction alone; the realised intensity of @tbl-response-gap also
#' depends on the sample and on the distribution of the criterion),
#' $r$ the accuracy of the criterion as a predictor of genetic value, and
#' $\sigma_A$ the additive standard deviation [@falconer1996].^[No chapter locator is
#' given, here or for the infinite-population intensity: the cited textbook was
#' not available to check one.] The equation is used here
#' in the accuracy form $i\,r\,\sigma_A$, which for selection on the phenotype,
#' where $r = h$ with $h^2$ the heritability, is the familiar
#' $i\,h\,\sigma_A$. Here the genetic value
#' of the hybrids is the vector $\mathbf{X}\boldsymbol\beta$ (`gv`), purely additive in the
#' marker coding by construction of `simulate_pools()` (no dominance, $d_k \equiv 0$),
#' so the genotypic value of a hybrid equals its additive value and $\sigma_A$ is
#' estimated by `sd(gv)`; with dominance the genetic selection differential, the
#' realised response of @tbl-response-breeders, would involve the genotypic standard
#' deviation, and $\sigma_A$ would not stand for it. `sel_intensity()` returns $i$; later chapters use it inside the
#' usefulness criterion (@sec-stages) and, in @sec-alphasimr, in a replicated check
#' of an equation of this form on a different object. @tbl-response-breeders sets
#' the predicted response of @eq-response-breeders beside the realised one for the
#' top `r cfg$n_sel` hybrids on the index.
#' 
#' **What "response" means in this chapter.** The realised response is the mean
#' genetic value of the selected hybrids minus the mean over all candidates: the
#' genetic selection differential on the hybrids that were selected, not the change
#' transmitted to a next generation. In the programme of @sec-hybrid-programme the
#' hybrids are not recycled, lines are (assumption A3 there), so what a cycle
#' transmits is a line's value against a tester pool, a different object from the
#' differential measured here. The comparison of @tbl-response-breeders therefore asks one thing: whether
#' @eq-response-breeders reproduces the genetic selection differential of
#' truncation selection on this generator. It is not a test of the response
#' transmitted across cycles.
#' 
## -----------------------------------------------------------------------------
#| include: false
cap_breeders <- sprintf("One round of truncation selection of the top %d of the %d hybrids on the index (`simulate_pools()`, %s, seed %d). $i$: normal-theory selection intensity of the selected fraction; $r$: correlation between index and true genetic value; $\\sigma_A$: standard deviation of the true genetic value; predicted: $i\\\\,r\\\\,\\sigma_A$ (@eq-response-breeders); realised: mean genetic value of the selected minus that of all hybrids. Genetic values in simulation units.", cfg$n_sel, N_hyb, cfg_txt, cfg$seed)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-response-breeders
#| tbl-cap: !expr cap_breeders
n_sel <- cfg$n_sel
N     <- nrow(X)
i_norm <- sel_intensity(n_sel / N)
r      <- cor(I, gv)
sel    <- order(I, decreasing = TRUE)[seq_len(n_sel)]

fmt(data.frame(
  quantity = c("intensity i", "accuracy r", "additive s.d. (sim. units)",
               "predicted response (sim. units)", "realised response (sim. units)"),
  value    = c(i_norm, r, sd(gv), i_norm * r * sd(gv), mean(gv[sel]) - mean(gv))), 3)

#' 
#' In this single draw (seed `r cfg$seed`) the equation overpredicts, by about `r round(100 * (1 - (mean(gv[sel]) - mean(gv)) / (i_norm * r * sd(gv))))` percent (how this draw ranks among replicate draws is given after
#' @tbl-response-replicated). In this comparison the *gap* is the predicted minus
#' the realised response, positive for an overprediction. @tbl-response-gap
#' gives the quantities from which that gap splits into an intensity part (the
#' predicted response minus the response with the realised intensity) and a residual
#' part (minus the mean regression residual over the selected set,
#' @eq-response-gap-residual).
#' 
## -----------------------------------------------------------------------------
#| include: false
cap_gap <- sprintf("Quantities that split the gap (predicted minus realised response) of @tbl-response-breeders into intensity and residual parts (same draw: top %d of the %d hybrids on the index, `simulate_pools()`, %s, seed %d). Intensities: normal-theory value of the selected fraction and realised standardised selection differential on the index. Responses: @eq-response-breeders with the realised intensity; the regression of genetic value on the index times the selection differential; the realised response. Last row: skewness of the standardised index. Responses in simulation units.", cfg$n_sel, N_hyb, cfg_txt, cfg$seed)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-response-gap
#| tbl-cap: !expr cap_gap
i_real <- (mean(I[sel]) - mean(I)) / sd(I)
b      <- cov(gv, I) / var(I)                 # regression of value on criterion
stopifnot(mean(gv[sel]) - mean(gv) < i_norm * r * sd(gv))   # "overpredicts"
fmt(data.frame(
  quantity = c("intensity, normal theory", "intensity, realised",
               "response with realised intensity (sim. units)",
               "response from regression (sim. units)",
               "realised response (sim. units)", "index skewness"),
  value    = c(i_norm, i_real, i_real * r * sd(gv),
               b * (mean(I[sel]) - mean(I)), mean(gv[sel]) - mean(gv),
               mean(scale(I)^3))), 3)

#' 
#' Two identities can be read off it. First, the response from regression and the
#' response with realised intensity are the same quantity written twice, since,
#' identically,
#' 
#' $$b_{\mathrm{gv}\cdot I}\,S_I \;=\; i_{\text{real}}\,r\,\sigma_A$$ {#eq-response-gap-intensity}
#' 
#' with $b_{\mathrm{gv}\cdot I} = \operatorname{Cov}(\mathrm{gv}, I)/\operatorname{Var}(I)$
#' the regression coefficient of genetic value on the index (`b` in the code),
#' $S_I$ the selection differential on the index,
#' $i_{\text{real}} = S_I/\operatorname{sd}(I)$,
#' $r = \operatorname{Cov}(\mathrm{gv}, I)/(\operatorname{sd}(\mathrm{gv})\operatorname{sd}(I))$ and
#' $\sigma_A = \operatorname{sd}(\mathrm{gv})$, all on the $N - 1$ scale, which cancels.
#' Second, the regression residual
#' $\nu = \mathrm{gv} - \overline{\mathrm{gv}} - b_{\mathrm{gv}\cdot I}\,(I - \bar I)$
#' has mean zero over the candidates, so the realised response minus the response
#' from regression is exactly the mean residual over the selected set,
#' $\bar\nu_{\text{sel}}$:
#' 
#' $$\text{realised response} \;-\; b_{\mathrm{gv}\cdot I}\,S_I \;=\; \bar\nu_{\text{sel}}$$ {#eq-response-gap-residual}
#' 
#' The part of the gap that is not an intensity effect is
#' $-\bar\nu_{\text{sel}}$, minus the selected hybrids' average departure from the
#' linear regression of genetic value on the index. The chunk below asserts both, to the relative
#' tolerance `r fmt_sci(tol_exact, 1)` of the setup.
#' 
## -----------------------------------------------------------------------------
#| label: response-identity
S_I  <- mean(I[sel]) - mean(I)
nu   <- (gv - mean(gv)) - b * (I - mean(I))
dev1 <- dev_rel(b * S_I, i_real * r * sd(gv))
dev2 <- dev_rel((mean(gv[sel]) - mean(gv)) - b * S_I, mean(nu[sel]))
stopifnot(dev1 < tol_exact, dev2 < tol_exact, abs(mean(nu)) < tol_exact)

#' 
#' Deviations: for @eq-response-gap-intensity, `r if (dev1 == 0) "exactly 0" else fmt_sci(dev1)`; for @eq-response-gap-residual, `r fmt_sci(dev2)`; the
#' mean residual over the selected hybrids is `r fmt(mean(nu[sel]), 3)` simulation
#' units.
#' 
#' What this check can find is limited by its construction. $r$ and $\sigma_A$ are
#' computed in the sample from the true values, and the index is the genetic value
#' plus independent normal noise, so only two things can separate the realised from
#' the predicted response: the realised intensity and the mean residual. By
#' @eq-response-gap-intensity and @eq-response-gap-residual the gap (predicted minus realised,
#' `r fmt(i_norm * r * sd(gv) - (mean(gv[sel]) - mean(gv)), 3)` simulation units)
#' is exactly the intensity part $(i - i_{\text{real}})\,r\,\sigma_A$,
#' `r fmt((i_norm - i_real) * r * sd(gv), 3)`, plus the residual part
#' $-\bar\nu_{\text{sel}}$, `r fmt(-mean(nu[sel]), 3)`, so in this draw the residual
#' part is
#' `r round(100 * -mean(nu[sel]) / (i_norm * r * sd(gv) - (mean(gv[sel]) - mean(gv))))`
#' percent of the gap. Estimation error in $r$ or $\sigma_A$, which a breeder
#' using the equation would face, is not part of the check.
#' 
#' With $N =$ `r N` candidates and $n =$ `r n_sel` selected,
#' $i = \varphi(z)/(n/N)$, with $z$ the standard-normal truncation point that
#' leaves a fraction $n/N$ above it and $\varphi$ the standard-normal density, is
#' the intensity of an infinitely large normal population [@falconer1996].
#' At this finite $N$ the expected standardised
#' mean of the top $n$ of $N$ independent normal draws is smaller. A single draw
#' cannot tell whether the remaining gap is structural or sampling, so
#' @tbl-response-replicated repeats the same `simulate_pools()` call over `r cfg$n_seeds` seeds,
#' and the finite-$N$ intensity is estimated from `r cfg$n_mc` normal samples.
#' 
## -----------------------------------------------------------------------------
#| include: false
cap_rep <- sprintf("The single draw of @tbl-response-breeders repeated over seeds 1 to %d of the same `simulate_pools()` call (%s; top %d of %d hybrids on the index). Per quantity: mean over seeds, standard error of that mean (s.d./$\\sqrt{%d}$), minimum and maximum. Relative gap: the gap (predicted minus realised response, @eq-response-breeders) divided by the predicted response, that is $1 -$ realised/predicted, dimensionless and positive for an overprediction, and its two additive parts, intensity ($1 - i_{\\text{real}}/i$) and residual (minus the mean regression residual of the selected, divided by the predicted response); realised intensity: standardised selection differential on the index; skewness of the standardised index.", cfg$n_seeds, cfg_txt, cfg$n_sel, N_hyb, cfg$n_seeds)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-response-replicated
#| tbl-cap: !expr cap_rep
one_seed <- function(s) {
  sm <- simulate_pools(n_A = book_cfg$n_pool_A, n_B = book_cfg$n_pool_B,
                       m = book_cfg$m, fst = cfg$fst, n_qtl = cfg$n_qtl,
                       h2 = cfg$h2, seed = s)
  g  <- drop(sm$X %*% sm$beta)
  Ix <- sm$index
  top <- order(Ix, decreasing = TRUE)[seq_len(n_sel)]
  i_th   <- sel_intensity(n_sel / length(Ix))
  i_obs  <- (mean(Ix[top]) - mean(Ix)) / sd(Ix)
  res    <- (g - mean(g)) - cov(g, Ix) / var(Ix) * (Ix - mean(Ix))
  pred   <- i_th * cor(Ix, g) * sd(g)
  c(rel_gap = 1 - (mean(g[top]) - mean(g)) / pred,
    rel_int = 1 - i_obs / i_th,
    rel_res = -mean(res[top]) / pred,
    i_real  = i_obs,
    skew    = mean(scale(Ix)^3))
}
rep_seeds <- t(vapply(seq_len(cfg$n_seeds), one_seed, numeric(5)))
n_rep  <- nrow(rep_seeds)
gap_se <- sd(rep_seeds[, "rel_gap"]) / sqrt(n_rep)
dev_split <- dev_rel(rep_seeds[, "rel_gap"],
                     rep_seeds[, "rel_int"] + rep_seeds[, "rel_res"])
stopifnot(dev_split < tol_exact,
          abs(mean(rep_seeds[, "rel_gap"])) < cfg$k_gap * gap_se)   # the claim below

set.seed(cfg$seed_mc)
i_finite <- replicate(cfg$n_mc, {
  z <- rnorm(N)
  (mean(sort(z, decreasing = TRUE)[seq_len(n_sel)]) - mean(z)) / sd(z)
})

fmt(data.frame(
  quantity = c("relative gap 1 - realised/predicted", "relative gap, intensity part",
               "relative gap, residual part", "realised intensity", "index skewness"),
  `mean over seeds` = colMeans(rep_seeds),
  `s.e.`            = apply(rep_seeds, 2, sd) / sqrt(n_rep),
  minimum           = apply(rep_seeds, 2, min),
  maximum           = apply(rep_seeds, 2, max),
  row.names = NULL, check.names = FALSE), 3)

#' 
#' The last condition of that `stopifnot()` is the chapter's own claim, not an
#' identity: $|\hat\mu_{\text{gap}}| < `r cfg$k_gap`\,\mathrm{s.e.}$, with
#' $\hat\mu_{\text{gap}}$ the mean relative gap over the $n_{rep} =$ `r n_rep` seeds,
#' $\mu_{\text{gap}}$ its true value and the s.e. estimated from the same seeds. For
#' normal per-seed gaps (an assumption not checked here)
#' $\hat\mu_{\text{gap}}/\mathrm{s.e.}$ follows a $t$ distribution with
#' $n_{rep} - 1$ degrees of freedom, non-central with parameter
#' $\mu_{\text{gap}}\sqrt{n_{rep}}/s_{\text{gap}}$ ($s_{\text{gap}}$ the per-seed
#' s.d. of the relative gap, taken at its sample value).
#' 
## -----------------------------------------------------------------------------
#| label: response-gap-error-rates
s_gap    <- sd(rep_seeds[, "rel_gap"])
p_accept <- function(delta) {          # P(rule holds) at a true mean gap delta
  ncp <- delta * sqrt(n_rep) / s_gap
  pt(cfg$k_gap, n_rep - 1, ncp = ncp) - pt(-cfg$k_gap, n_rep - 1, ncp = ncp)
}
false_alarm <- 1 - p_accept(0)
delta_pow   <- uniroot(function(d) (1 - p_accept(d)) - cfg$power, c(0, 10 * s_gap))$root
stopifnot(isTRUE(all.equal(false_alarm, 2 * pt(-cfg$k_gap, n_rep - 1))))
# interval of the mean gap (t.test() as the oracle) and place of the worked draw
gap_mean <- mean(rep_seeds[, "rel_gap"])
gap_ci   <- gap_mean + c(-1, 1) * qt((1 + cfg$level) / 2, n_rep - 1) * gap_se
gap_1    <- rep_seeds[[cfg$seed, "rel_gap"]]
rank_1   <- rank(-rep_seeds[, "rel_gap"])[cfg$seed]          # 1 = largest gap
z_1      <- (gap_1 - gap_mean) / s_gap
stopifnot(
  isTRUE(all.equal(gap_ci, as.vector(t.test(rep_seeds[, "rel_gap"],
                                             conf.level = cfg$level)$conf.int))),
  # row cfg$seed is the draw of the single-seed table
  dev_rel(gap_1, 1 - (mean(gv[sel]) - mean(gv)) / (i_norm * r * sd(gv))) < tol_exact,
  # directions the prose states: an overprediction, above the mean of the seeds
  gap_1 > 0, z_1 > 0)

#' 
#' At $\mu_{\text{gap}} = 0$ the rule fails, a false alarm that stops the render,
#' in `r fmt(100 * false_alarm, 1)` percent of seed sets. With
#' $s_{\text{gap}} =$ `r fmt(s_gap, 3)` it fails with probability `r cfg$power` at
#' $|\mu_{\text{gap}}| =$ `r fmt(delta_pow, 3)`, and less often for smaller
#' $|\mu_{\text{gap}}|$. A passing assertion therefore does not exclude a gap of that
#' size; what the seeds exclude is read from the interval of the mean relative gap.
#' 
#' Over the `r n_rep` seeds the mean relative gap is `r fmt(gap_mean, 3)`
#' (standard error `r fmt(gap_se, 3)`), the
#' prediction exceeds the realised response in `r sum(rep_seeds[, "rel_gap"] > 0)`
#' of `r n_rep` seeds, and the mean realised intensity is
#' `r fmt(mean(rep_seeds[, "i_real"]), 3)` against a finite-$N$ normal expectation
#' of `r fmt(mean(i_finite), 3)` (s.d. `r fmt(sd(i_finite), 3)`) and the
#' infinite-population value `r fmt(i_norm, 3)`. Per seed the relative gap, the gap
#' divided by the predicted response, is the sum of an intensity part,
#' $1 - i_{\text{real}}/i$, and a residual part,
#' $-\bar\nu_{\text{sel}}/(i\,r\,\sigma_A)$ (asserted in the chunk, deviation
#' `r if (dev_split == 0) "exactly 0" else fmt_sci(dev_split)`);
#' @tbl-response-replicated gives both over the seeds. That finite-$N$ s.d. is the one of
#' $N$ independent normal draws; across the `r n_rep` seeds the realised intensity
#' has s.d. `r fmt(sd(rep_seeds[, "i_real"]), 3)`. The hybrids of one factorial are
#' not independent draws (each shares a parent with
#' `r book_cfg$n_pool_A + book_cfg$n_pool_B - 2` others), which is a possible reason
#' for the difference and is not tested here. The index skewness is reported
#' because the normal-theory $i$ assumes a normal criterion; whether it accounts
#' for any part of the gap is not tested either.
#' 
#' The replicated mean gap is within `r cfg$k_gap` standard errors of zero: no mean gap is
#' detected at this scale. What `r n_rep` seeds can resolve is given by the `r 100 * cfg$level` percent
#' $t_{n_{rep}-1}$ interval of the mean relative gap,
#' [`r fmt(gap_ci[1], 3)`, `r fmt(gap_ci[2], 3)`] (under
#' the same normality assumption on the per-seed gaps): true mean gaps inside it are not
#' excluded, and the result is not a proof that the gap is zero.
#' 
#' The seed-`r cfg$seed` draw of @tbl-response-breeders is one of the `r n_rep`
#' seeds, not an independent replicate, and its relative gap,
#' `r fmt(gap_1, 3)`, has rank
#' `r rank_1` of `r n_rep` with the gaps ordered
#' from the largest`r if (rank_1 == 1) ": the worked example is the largest overprediction of the set" else ""`. Whether one draw
#' is typical is judged against the spread of single draws, $s_{\text{gap}}$, not against
#' the standard error of their mean; the seed-`r cfg$seed` gap lies
#' `r fmt(z_1, 2)`
#' per-seed s.d. above the mean of the `r n_rep`. Read with the mean above, this is
#' compatible with the seed-`r cfg$seed` overprediction being a large draw from a
#' distribution centred near zero; `r n_rep` seeds cannot tell that from a small
#' bias inside the interval.
#' 
#' Limits of scope: only the teaching scale
#' (`r cfg_txt`) was measured, so nothing here
#' says how the gap behaves at production scale or under selection across cycles;
#' the object is the genetic selection differential of the selected hybrids on an
#' additive trait (see the definition of response before @tbl-response-breeders), not a transmitted response.
#' The replicated sweep of @sec-alphasimr tests the equation on a different object,
#' the change in the progeny mean, with $r$ taken against the breeding value
#' because that trait has dominance, so it is not a replication of this check and
#' its numbers are not reproduced here.
#' 
#' ## Genic variance, and what it has to do with gene diversity {#sec-response-genic}
#' 
#' The additive variance in @eq-response-breeders is not a fixed property of the
#' population. Split it in two.
#' 
#' **Genic variance** is what the loci would contribute if they were independent:
#' 
#' $$V_{\text{genic}} \;=\; \sum_k \beta_k^2 \operatorname{Var}(x_k)$$ {#eq-response-genic}
#' 
#' with $\beta_k$ the effect of marker $k$ and $x_k$ its hybrid genotype. This is a
#' definition of the chapter, not a result attributed to a source.
#' 
#' **Realised variance** is what the population actually has, $\operatorname{Var}
#' (\mathbf{X}\boldsymbol\beta)$, which is the $\beta_k\beta_l$-weighted sum of all
#' the entries of the covariance matrix of the $x_k$ rather than only of its
#' diagonal. The difference is exactly the covariance term
#' of @eq-response-ld, an identity of the covariance matrix that needs no source:
#' 
#' $$\operatorname{Var}(\mathbf{X}\boldsymbol\beta) - V_{\text{genic}}
#' \;=\; 2\sum_{k<l}\beta_k\beta_l \operatorname{Cov}(x_k, x_l)$$ {#eq-response-ld}
#' 
#' In this chapter "the covariance term" is always the right-hand side of
#' @eq-response-ld (`ld` in the code), whatever produced it. When it is produced by
#' selection it is gametic-phase disequilibrium among trait loci, and the
#' reduction of the additive variance below its genic value that directional
#' selection produces in this way is what the book calls the Bulmer effect.
#' @bulmer1971 is the reference for that mechanism, for selection that reduces the
#' phenotypic variance, as truncation does (the primary text was not read for this
#' book, and the statement is reported, not checked). The term that
#' @tbl-response-genic evaluates for the seed-`r cfg$seed` draw is a different thing, and
#' three assumptions decide what it is. (i) In `simulate_pools()` the genotypes of
#' the lines are drawn independently across loci given the pool frequencies. (ii)
#' No selection precedes the evaluation. (iii) Each pool has finitely many lines
#' (`r book_cfg$n_pool_A` + `r book_cfg$n_pool_B` here). Over the complete A $\times$ B factorial, an identity of the
#' design is
#' 
#' $$\operatorname{Cov}(x_k, x_l) \;=\; \frac{\operatorname{Cov}_A(u_k, u_l) +
#' \operatorname{Cov}_B(v_k, v_l)}{4},$$ {#eq-response-cov-design}
#' 
#' with $\operatorname{Cov}_A$ and
#' $\operatorname{Cov}_B$ the covariances across the lines of each pool (up to the
#' $N$ against $N - 1$ divisor), so no between-pool term enters. Under (i) and (ii)
#' each of the two pool covariances has expectation zero, so the term of
#' @tbl-response-genic is the sampling covariance among loci of `r book_cfg$n_pool_A` + `r book_cfg$n_pool_B` founder lines, with expectation
#' zero; by (iii) it is not zero in a draw, and its sign and size change with the
#' seed. The seed-`r cfg$seed` value therefore cannot be read as the size or the sign of a
#' Bulmer effect. Measuring a selection-induced term needs a control in which the
#' same founders are selected at random, which is what @sec-limits does.
#' 
## -----------------------------------------------------------------------------
#| include: false
cap_genic <- sprintf("Realised variance $\\operatorname{Var}(\\mathbf{X}\\boldsymbol\\beta)$, genic variance (@eq-response-genic, `genic_var()`) and their difference, the covariance term of @eq-response-ld (here the sampling covariance among loci of the %d + %d founder lines, expectation zero), over the %d hybrids of the seed-%d draw (%d + %d lines, %d markers, %d QTL). Variances in squared simulation units.", book_cfg$n_pool_A, book_cfg$n_pool_B, N_hyb, cfg$seed, book_cfg$n_pool_A, book_cfg$n_pool_B, book_cfg$m, cfg$n_qtl)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-response-genic
#| tbl-cap: !expr cap_genic
Cx  <- cov(X)
ld  <- sum(outer(sim$beta, sim$beta) * Cx) - sum(sim$beta^2 * diag(Cx))
V_genic <- genic_var(X, sim$beta)
dev_ld     <- dev_rel(var(gv) - V_genic, ld)
dev_oracle <- dev_rel(V_genic, ref_genic_var(X, sim$beta))
stopifnot(dev_ld < tol_exact, dev_oracle < tol_exact)
fmt(data.frame(
  quantity = c("realised variance", "genic variance", "covariance term"),
  `value (sim. units squared)` = c(var(gv), V_genic, var(gv) - V_genic),
  check.names = FALSE), 4)

#' 
#' Deviations, relative to the larger of 1 and the quantity (tolerance
#' `r fmt_sci(tol_exact, 1)`): of the covariance term from the sum of the
#' off-diagonal covariance matrix (@eq-response-ld) `r fmt_sci(dev_ld)`; of
#' `genic_var()` from the literal oracle `ref_genic_var()` `r fmt_sci(dev_oracle)`.
#' 
#' The design identity @eq-response-cov-design is asserted next in
#' population-divisor form on the seed-`r cfg$seed` draw, and the distribution of the term is
#' computed over the `r cfg$n_seeds` seeds of @tbl-response-replicated and over a
#' disjoint block of `r n_blk` seeds, so that the reading of the seed-`r cfg$seed` value does
#' not rest on a block that contains it.
#' 
## -----------------------------------------------------------------------------
#| label: response-cov-term
U <- sim$GL[sim$pool == "A", ]
V <- sim$GL[sim$pool == "B", ]
pop_cov <- function(M) cov(M) * (nrow(M) - 1) / nrow(M)       # divisor n
dev_fact <- dev_rel(Cx * (N - 1) / N, (pop_cov(U) + pop_cov(V)) / 4)
stopifnot(dev_fact < tol_exact)

ld_seeds <- seq_len(cfg$n_seeds + n_blk)
ld_by_seed <- t(vapply(ld_seeds, function(s) {
  sm <- simulate_pools(n_A = book_cfg$n_pool_A, n_B = book_cfg$n_pool_B,
                       m = book_cfg$m, fst = cfg$fst, n_qtl = cfg$n_qtl,
                       h2 = cfg$h2, seed = s)
  g  <- drop(sm$X %*% sm$beta)
  vg <- genic_var(sm$X, sm$beta)
  c(term = var(g) - vg, share = (var(g) - vg) / vg)
}, numeric(2)))
blk1 <- ld_by_seed[seq_len(cfg$n_seeds), , drop = FALSE]
blk2 <- ld_by_seed[cfg$n_seeds + seq_len(n_blk), , drop = FALSE]
term_se  <- sd(blk2[, "term"]) / sqrt(n_blk)
z_term   <- mean(blk2[, "term"]) / term_se
# Claim "expectation zero": |z| < k_z; false alarm 2 * pt(-k_z, n_blk - 1) per seed set.
stopifnot(abs(z_term) < cfg$k_z)
stopifnot(dev_rel(ld_by_seed[cfg$seed, "term"], var(gv) - V_genic) < tol_exact,
          # "spread, not an effect": the worked share is within 2 s.d. of zero
          abs(ld_by_seed[cfg$seed, "share"]) < 2 * sd(blk2[, "share"]))

#' 
#' On the pool covariances, @eq-response-cov-design holds to a relative deviation of
#' `r fmt_sci(dev_fact)` (tolerance `r fmt_sci(tol_exact, 1)`). Over seeds 1 to
#' `r cfg$n_seeds` the term has mean `r fmt(mean(blk1[, "term"]), 3)` (s.e.
#' `r fmt(sd(blk1[, "term"]) / sqrt(cfg$n_seeds), 3)`) and is negative in
#' `r sum(blk1[, "term"] < 0)` of them. Over the disjoint seeds
#' `r cfg$n_seeds + 1` to `r cfg$n_seeds + n_blk` its mean is
#' `r fmt(mean(blk2[, "term"]), 3)` (s.e. `r fmt(term_se, 3)`, so
#' the mean divided by its s.e. is `r fmt(z_term, 2)`, inside the $\pm$ `r cfg$k_z` the chunk asserts; false alarm
#' `r fmt(100 * 2 * pt(-cfg$k_z, n_blk - 1), 1)` percent per seed set), and its share of the genic variance has mean
#' `r fmt(mean(blk2[, "share"]), 3)` and s.d. `r fmt(sd(blk2[, "share"]), 3)`. The
#' seed-`r cfg$seed` value, a share of `r fmt(ld_by_seed[cfg$seed, "share"], 3)`, lies
#' `r fmt(abs(ld_by_seed[cfg$seed, "share"]) / sd(blk2[, "share"]), 2)` s.d. from
#' zero: it is the spread of the sampling covariance among loci, not an effect.
#' What the replicated test can and cannot show follows from the generator:
#' `simulate_pools()` redraws $\boldsymbol\beta$ with every seed, independent and of
#' mean zero, so $E[\beta_k\beta_l] = 0$ for $k \neq l$ and the term
#' $2\sum_{k<l}\beta_k\beta_l\operatorname{Cov}(x_k, x_l)$ has expectation zero for
#' *any* genotype matrix. The $\pm$ `r cfg$k_z` test therefore describes the spread of the
#' term over draws; it is not evidence for assumptions (i) and (ii), which it could
#' not reject whether or not they held.
#' 
#' How does $V_{\text{genic}}$ relate to gene diversity? The answer is
#' derived under three conditions: the trait is additive (no dominance, $d_k = 0$,
#' and no epistasis), the parent lines are inbred, and the hybrids are the complete
#' A $\times$ B factorial of those lines. Let $p_{Ak}$ and
#' $p_{Bk}$ be the frequencies of the allele coded 1 at locus $k$ among the inbred
#' lines of pools A and B, $q = 1 - p$ (so $\bar q_k = 1 - \bar p_k$), and $\bar p_k = (p_{Ak} + p_{Bk})/2$ the
#' hybrid-pool frequency. A hybrid of the complete A $\times$ B factorial carries
#' $x_k = (u_k + v_k)/2$, with $u_k \in \{0, 1\}$ the allele of its pool-A parent
#' and $v_k \in \{0, 1\}$ that of its pool-B parent (the $u_{ik}$, $v_{jk}$ of
#' @sec-hybrid-programme without the line index). Over the complete factorial every
#' pool-A line is crossed with every pool-B line once, so $u_k$ and $v_k$ are
#' uncorrelated across the hybrids, with means $p_{Ak}$ and $p_{Bk}$, and
#' (population-variance scale)
#' 
#' $$\operatorname{Var}(x_k) \;=\; \frac{p_{Ak}q_{Ak} + p_{Bk}q_{Bk}}{4}
#' \;=\; \frac{\bar p_k \bar q_k}{2} - \frac{(p_{Ak} - p_{Bk})^2}{8}.$$ {#eq-response-hybrid-var}
#' 
## -----------------------------------------------------------------------------
#| label: response-hybrid-var
pA <- colMeans(U)
pB <- colMeans(V)
pH <- (pA + pB) / 2
v_pop <- colMeans(X^2) - colMeans(X)^2                    # population scale (divisor N)
dev_var1 <- dev_rel(v_pop, (pA * (1 - pA) + pB * (1 - pB)) / 4)
dev_var2 <- dev_rel(v_pop, pH * (1 - pH) / 2 - (pA - pB)^2 / 8)
# scale: genic_var() and var(gv) use the divisor N - 1
dev_scale <- dev_rel(V_genic, N / (N - 1) * sum(sim$beta^2 * v_pop))
# equal effects (beta = 1 at all m loci): sum(v_pop) = m * GD_WS / 4, GD_T = GD_WS + GD_BS
m_loc <- ncol(X)
GD_WS <- mean(pA * (1 - pA) + pB * (1 - pB))
GD_BS <- mean((pA - pB)^2 / 2)
GD_T  <- mean(2 * pH * (1 - pH))
dev_eq1 <- dev_rel(sum(v_pop), m_loc * GD_WS / 4)
dev_eq2 <- dev_rel(GD_T, GD_WS + GD_BS)
stopifnot(c(dev_var1, dev_var2, dev_scale, dev_eq1, dev_eq2) < tol_exact)
# special case (a), pA = pB: all ordered pairs of pool-A lines, self-pairs
# included (the A x A factorial), have Var(x_k) = pA qA / 2 at every locus
aa  <- expand.grid(i = seq_len(nrow(U)), j = seq_len(nrow(U)))
XAA <- (U[aa$i, , drop = FALSE] + U[aa$j, , drop = FALSE]) / 2
dev_mix <- dev_rel(colMeans(XAA^2) - colMeans(XAA)^2, pA * (1 - pA) / 2)
# the package partition on all hybrids: GD_WI = 0 (inbred parents), GD_BI = GD_WS
ctx <- ctx_from_pools(sim)
gp  <- gd_partition(seq_len(N), ctx)
dev_part <- dev_rel(gp[c("GD_T", "GD_WI", "GD_BI", "GD_BS")], c(GD_T, 0, GD_WS, GD_BS))
stopifnot(dev_mix < tol_exact, dev_part < tol_exact)
ok <- pH > 0 & pH < 1
ratio <- v_pop[ok] / (pH * (1 - pH))[ok]

#' 
#' Deviations (tolerance `r fmt_sci(tol_exact, 1)`, relative to the larger of 1 and
#' the quantity): the two forms of @eq-response-hybrid-var against the empirical
#' population variance of the hybrids, `r fmt_sci(dev_var1)` and
#' `r fmt_sci(dev_var2)`; the scale factor $N/(N-1)$, `r fmt_sci(dev_scale)`; the two
#' equal-effect statements of case (b), `r fmt_sci(dev_eq1)` and `r fmt_sci(dev_eq2)`; the
#' mixture-base case $p_{Ak} = p_{Bk}$, $\operatorname{Var}(x_k) = p_{Ak}q_{Ak}/2$ over
#' the A $\times$ A factorial of the pool-A lines (every ordered pair, self-pairs
#' included), `r fmt_sci(dev_mix)`; and $GD_T$, $GD_{WI} = 0$, $GD_{BI} = GD_{WS}$ and
#' $GD_{BS}$ from `gd_partition()` on all `r N` hybrids, `r fmt_sci(dev_part)`.
#' 
#' The formula is on the population-variance scale (divisor $N$);
#' `genic_var()` and `var(gv)` use the divisor $N - 1$, so for this factorial
#' `genic_var(X, beta)` equals $N/(N-1)\sum_k \beta_k^2\,(p_{Ak}q_{Ak} +
#' p_{Bk}q_{Bk})/4$ exactly (the factor $N/(N-1)$ on the population-scale genic variance): here
#' `r fmt(sum(sim$beta^2 * v_pop), 4)` on the population scale and `r fmt(V_genic, 4)` from `genic_var()`, a ratio of
#' `r fmt(V_genic / sum(sim$beta^2 * v_pop), 5)` against $N/(N-1) =$ `r fmt(N / (N - 1), 5)`. The
#' per-locus variance entering $V_{\text{genic}}$ (@eq-response-genic) is therefore not
#' proportional to $\bar p_k \bar q_k$: the ratio $\operatorname{Var}(x_k)/(\bar p_k \bar q_k)$ ranges
#' from `r fmt(min(ratio), 3)` to
#' `r fmt(max(ratio), 3)` across these loci. Gene diversity
#' of the hybrid pool, $\frac{1}{m}\sum_k 2 \bar p_k \bar q_k$, is $GD_T$ of
#' @eq-hp-gd for the complete factorial of inbred lines with equal pool weights
#' (@sec-subdivided, @tbl-keystone). It contains the between-pool term $GD_{BS} =
#' \frac{1}{m}\sum_k (p_{Ak} - p_{Bk})^2/2$ that @eq-response-hybrid-var removes
#' (since $2\bar p_k\bar q_k = p_{Ak}q_{Ak} + p_{Bk}q_{Bk} + (p_{Ak} - p_{Bk})^2/2$),
#' while $V_{\text{genic}}$ among hybrids sees only the within-pool part
#' $GD_{WS} = \frac{1}{m}\sum_k (p_{Ak}q_{Ak} + p_{Bk}q_{Bk})$, weighted by squared
#' effect. $GD_{WS} = GD_{WI} + GD_{BI}$ (@eq-gd-partition), so with inbred parents
#' ($GD_{WI} = 0$) it is the $GD_{BI}$ that @sec-subdivided names: the two symbols
#' are one number here, and this chapter writes $GD_{WS}$ because the sum
#' over the two pools is what enters $V_{\text{genic}}$. The inference, under the
#' three conditions above, is that gene diversity bears on genic variance only
#' through the within-pool terms $H_{S,k} = p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$, whose mean over
#' all markers is $GD_{WS}$. The population-scale genic variance is
#' $\sum_k \beta_k^2 H_{S,k}/4$, and over the set of trait loci $\sum_k \beta_k^2 H_{S,k}$
#' is the number of those loci times
#' $[\overline{\beta^2}\,\bar H_S + \operatorname{Cov}(\beta_k^2, H_{S,k})]$ (means and
#' covariance across the trait loci, divisor their number). Genic variance therefore
#' moves in proportion to $GD_{WS}$ exactly when $\sum_k \beta_k^2 H_{S,k}$ stays in a
#' constant ratio to it. With the effects $\beta_k$ fixed, as in this additive model,
#' a condition on the terms of the bracket that is sufficient for this, though not
#' necessary, is that at every time point compared $\bar H_S$ over the trait loci is in
#' a constant ratio to $GD_{WS}$, and $\operatorname{Cov}(\beta_k^2, H_{S,k})$ is either
#' zero or also in a constant ratio to $GD_{WS}$. This chapter tests neither of these
#' two conditions.
#' 
#' Two special cases of the same formula fix the scope. (a) Equal pool
#' frequencies, $p_{Ak} = p_{Bk} = \bar p_k$: @eq-response-hybrid-var reduces to
#' $\operatorname{Var}(x_k) = \bar p_k\bar q_k/2$, the per-locus variance of the
#' intermated mixture base that @sec-subdivided derives, with its conditions and its
#' consequence for $GD_T$. (b) Hybrids of two pools never intermated, with effects of
#' equal size $\beta$ at all $m$ loci: on the population-variance scale
#' $V_{\text{genic}} = m\beta^2 GD_{WS}/4$, which equals $m\beta^2 GD_T/4$ only when
#' $GD_{BS} = 0$, that is, in case (a). The trait of this chapter (`r cfg$n_qtl` loci,
#' $N(0,1)$ effects) does not have equal effects at all loci, so (b) is a statement
#' about equal effects, not about the `gv` above.
#' 
#' Two restrictions of scope go with the identity. The first is the design. Over a
#' set $S$ of hybrids that is not the complete factorial, such as a selected set, the
#' alleles of the two parents can be associated, and by the algebra of the variance
#' of $(u_k + v_k)/2$,
#' 
#' $$\operatorname{Var}_S(x_k) \;=\; \frac{p_{Ak,w}q_{Ak,w} + p_{Bk,w}q_{Bk,w}}{4}
#' + \frac{\operatorname{Cov}_S(u_k, v_k)}{2},$$ {#eq-response-subset-var}
#' 
#' with $\operatorname{Var}_S$ and $\operatorname{Cov}_S$ taken over the hybrids of
#' $S$ (divisor the size of $S$), and $p_{Ak,w}$, $p_{Bk,w}$ the means of $u_k$ and
#' $v_k$ over those hybrids, that is, the pool frequencies with each parent line
#' weighted by its number of uses in $S$ (the usage-weighted frequencies $p_{A,w}$,
#' $p_{B,w}$ of @sec-heterosis-step4, later, at locus $k$;
#' $q_{Ak,w} = 1 - p_{Ak,w}$ and likewise for pool B). The last term is the
#' pairing term. The complete-factorial identity applies again to the factorial of
#' the lines of a following cycle if the parents of the selected hybrids found the
#' next pools in proportion to their use, the rule of `run_cycles()`
#' (@sec-hp-cycle); the next pool frequencies then equal $p_{Ak,w}$ and $p_{Bk,w}$ in
#' expectation, with the sampling of a finite number of new lines around them. It
#' says nothing about a later pool under a rule that recycles lines on testcross
#' merit.
#' 
#' The second is additivity. With dominance the average effect of an allele of one
#' pool depends on the allele frequencies of the testers (@sec-hybrid-programme), so
#' the general combining ability (GCA) variance, the object a cycle transmits, depends on the other pool's
#' frequency itself, and the variance among hybrids is no longer a function of
#' $p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$ alone. One locus is enough to show it: with the
#' two homozygotes worth $-1$ and $+1$ and the heterozygote $+1$ (complete
#' dominance), two pairs of pool frequencies with the same
#' $p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$ give different variances among hybrids. The chunk
#' below verifies @eq-response-subset-var on the `r cfg$n_sel` hybrids selected in
#' @tbl-response-breeders and computes that example exactly.
#' 
## -----------------------------------------------------------------------------
#| label: response-scope
# (1) a selected set is not the complete factorial: pairing term
U_S  <- sim$GL[sim$ped$a[sel], ]
V_S  <- sim$GL[sim$ped$b[sel], ]
X_S  <- X[sel, ]
pA_S <- colMeans(U_S)                              # usage-weighted frequencies
pB_S <- colMeans(V_S)
cov_S <- colMeans(U_S * V_S) - pA_S * pB_S
var_S <- colMeans(X_S^2) - colMeans(X_S)^2         # divisor |S|
no_pair <- (pA_S * (1 - pA_S) + pB_S * (1 - pB_S)) / 4
dev_sub <- dev_rel(var_S, no_pair + cov_S / 2)
pair_max <- max(abs(cov_S / 2))
# GD_T of the set, 1 - theta_S, is GD_WS + GD_BS at the usage-weighted frequencies
dev_gdS <- dev_rel(gene_diversity(sel, ctx),
                   mean(pA_S * (1 - pA_S) + pB_S * (1 - pB_S)) + mean((pA_S - pB_S)^2 / 2))
stopifnot(dev_rel(X_S, (U_S + V_S) / 2) < tol_exact, dev_sub < tol_exact,
          pair_max > tol_exact, dev_gdS < tol_exact)
# (2) dominance: exact enumeration at one locus; hom = +/- value of the
# homozygotes, het = value of the heterozygote
var_hyb <- function(pa, pb, hom, het) {
  gt <- expand.grid(u = 0:1, v = 0:1)
  w  <- dbinom(gt$u, 1, pa) * dbinom(gt$v, 1, pb)
  y  <- hom * (gt$u + gt$v - 1) + het * (gt$u + gt$v - 2 * gt$u * gt$v)
  sum(w * y^2) - sum(w * y)^2
}
p_dom <- rbind(c(pa = 0.2, pb = 0.2), c(pa = 0.2, pb = 0.8))
h_dom <- rowSums(p_dom * (1 - p_dom))
v_add <- apply(p_dom, 1, function(z) var_hyb(z[[1]], z[[2]], 1, 0))
v_dom <- apply(p_dom, 1, function(z) var_hyb(z[[1]], z[[2]], 1, 1))
stopifnot(isTRUE(all.equal(h_dom[1], h_dom[2])),
          isTRUE(all.equal(v_add, h_dom)),
          abs(v_dom[1] - v_dom[2]) > 0.1)

#' 
#' On the selected set, @eq-response-subset-var holds to a relative deviation of
#' `r fmt_sci(dev_sub)` (tolerance `r fmt_sci(tol_exact, 1)`), and the pairing term
#' reaches `r fmt(pair_max, 3)` in absolute value (the largest over loci; a variance
#' on the 0/0.5/1 coding). The gene diversity $1 - \theta_S$ of the same set equals
#' $GD_{WS} + GD_{BS}$ at the usage-weighted frequencies (deviation
#' `r fmt_sci(dev_gdS)`). In the one-locus example, at $(p_{Ak}, p_{Bk}) =$
#' (`r p_dom[1, 1]`, `r p_dom[1, 2]`) and (`r p_dom[2, 1]`, `r p_dom[2, 2]`), the sum
#' $p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$ is `r h_dom[1]` in both, the variance among hybrids
#' without dominance is `r fmt(v_add[1], 4)` and `r fmt(v_add[2], 4)`, and with
#' complete dominance it is `r fmt(v_dom[1], 4)` and `r fmt(v_dom[2], 4)`. The
#' within-pool conclusion of this section is therefore not established for a trait
#' with dominance.
#' 
#' As a proxy for the variance among hybrids, gene diversity is incomplete in two
#' further ways. It weights every locus equally, so it cannot distinguish a marker
#' carrying half the genetic variance from one carrying none. And -- more seriously -- no frequency-based metric sees the covariance term,
#' which $V_{\text{genic}}$ omits by definition (@eq-response-ld).
#' 
#' ::: {.callout-warning}
#' ## The frequency-based metrics cannot see the covariance term
#' 
#' Group coancestry $\theta_S$ -- the only metric the differential evolution (DE)
#' selector constrains -- gene diversity $GD_S = 1 - \theta_S$ (and $GD_T$,
#' @sec-coancestry, @sec-subdivided), the status number $N_s$ (@sec-ns), allelic
#' richness (@sec-catalogue) and the two inbreeding measures $F_{hom}$ and
#' $F_{drift}$ (@sec-genomic-era) are all functions of allele frequencies **one locus
#' at a time**. The covariance term of @eq-response-ld can change without any allele
#' frequency changing, and none of these registers it. Three metrics of
#' @sec-catalogue are not such functions: `eff_dim()`, computed from the spectrum of
#' the double-centred $\mathbf{f}$, and `ene()` and `ane()`, nearest-neighbour
#' statistics on $1 - \mathbf{f}$. They are multilocus quantities, but they weight
#' all loci equally, not by effect, and $\mathbf{f}$ does not change when the allele
#' coded 1 is swapped at any set of loci, while with the effects held that swap
#' reverses the sign of $\operatorname{Cov}(x_k, x_l)$ between a swapped and an
#' unswapped locus. None of the three can therefore give the sign of the covariance
#' term.
#' 
#' A flat gene diversity trajectory therefore does not imply flat additive variance,
#' for two separate reasons. First, $GD_T = GD_{WS} + GD_{BS}$, and for an additive
#' trait over the complete factorial only $GD_{WS}$ enters $V_{\text{genic}}$ among
#' hybrids (a selected set adds the pairing term of @eq-response-subset-var). $GD_T$
#' stays flat while $GD_{WS}$ falls if $GD_{BS}$ rises by exactly that loss. Under
#' neutral drift in two closed pools of equal weight that is not the expected
#' outcome: in expectation $GD_{BS}$ rises by half of what $GD_{WS}$ loses and
#' $GD_T$ falls by the other half, so the expected fall of $GD_T$ understates the
#' expected within-pool loss (@sec-subdivided); a single drift trajectory need not
#' satisfy these relations. Second, the covariance term of
#' @eq-response-ld is invisible to every one-locus metric, and enters $\sigma_A^2$
#' and from there the predicted $R$ of @eq-response-breeders. @sec-limits tests the
#' second reason only: it measures, against a random-selection control, whether
#' selection builds this term and how its size changes over cycles, and does not
#' compare a gene-diversity trajectory with a variance trajectory.
#' :::
#' 
#' The two statements on recoding, that swapping the coded allele leaves
#' $\mathbf{f}$ unchanged and that, with the effects held, it reverses the sign of
#' the covariance between a swapped and an unswapped locus, are checked with the
#' coded allele swapped at the first half of the markers.
#' 
## -----------------------------------------------------------------------------
#| label: response-recoding
# swapping the coded allele leaves f unchanged and, with the effects held, flips
# the sign of the covariance between a swapped and an unswapped locus
swapped <- seq_len(ncol(X) %/% 2)
X_sw <- X
X_sw[, swapped] <- 1 - X_sw[, swapped]
dev_swap <- max(dev_rel(molecular_coancestry(X_sw), ctx[["f"]]),
                dev_rel(cov(X_sw[, swapped], X_sw[, -swapped]),
                        -cov(X[, swapped], X[, -swapped])))
stopifnot(dev_swap < tol_exact)

#' 
#' The largest deviation of the two statements is
#' `r if (dev_swap == 0) "exactly 0" else fmt_sci(dev_swap)` (tolerance
#' `r fmt_sci(tol_exact, 1)`).
#' 
#' ## Combining ability against a tester pool
#' 
#' Additive variance is the variance of *breeding values* (the part of a genotypic
#' value that is a sum of average effects of the alleles carried), not of genotypic
#' values.
#' Two statements about combining ability separate the chapter's additive trait
#' from the dominance case, and the dominance assumption is declared where each is
#' made. The model of @eq-hp-gca-sca splits a hybrid value into the GCA
#' of the two parent lines and specific combining ability
#' (SCA) of the pair; the concepts are those of @sprague1942. The split of the
#' additive hybrid value is computed below. @sec-heterosis-gca-sca derives the
#' orthogonal split of a different quantity, the mid-parent heterosis of a cross
#' (@eq-het-gca-sca), which is zero in every cross without dominance.
#' 
#' *Without dominance* ($d_k \equiv 0$, the case of `gv`): the effect on the hybrid
#' value of substituting one allele at locus $k$ is $\beta_k/2$ whatever the pool it
#' is substituted into (a parental allele fixes one half of the hybrid coding
#' $x_k \in \{0, 1/2, 1\}$, so one substitution moves $x_k$ by $1/2$ and $\mathrm{gv}$ by
#' $\beta_k/2$; this is the additive effect of @sec-hybrid-programme and
#' @sec-heterosis for $d_k \equiv 0$, half the difference between the two homozygotes,
#' which here differ by $\beta_k$). Without dominance and without epistasis a line's
#' GCA does not depend on the tester set (@sec-hybrid-programme);
#' `gv` $= \mathbf{X}\boldsymbol\beta$ satisfies both conditions by construction. The value of the hybrid of
#' lines $i$ and $j$ is a sum of one term per parent,
#' $\sum_k \beta_k u_{ik}/2 + \sum_k \beta_k v_{jk}/2$ (`a_i` and `b_j` in the
#' code), so that in the notation of @eq-hp-gca-sca, written for the genetic values
#' (no plot error),
#' $\mathrm{gv}_{ij} = \mu + g^A_i + g^B_j + s_{ij}$ with $\mu$ the mean over the
#' factorial, $g^A_i = \sum_k \beta_k\,\delta u_{ik}/2$,
#' $g^B_j = \sum_k \beta_k\,\delta v_{jk}/2$ (where $\delta u_{ik} = u_{ik} - p_{Ak}$
#' and $\delta v_{jk} = v_{jk} - p_{Bk}$) and $s_{ij} = 0$. Over the complete
#' factorial $g^A_i$ and $g^B_j$ are uncorrelated, so
#' $\operatorname{Var}(\mathrm{gv}) = \operatorname{Var}(g^A_i) +
#' \operatorname{Var}(g^B_j)$: the whole $\sigma_A^2$ of
#' @eq-response-breeders is GCA variance, with no interaction part. The chunk
#' below computes the split from the factorial table of `gv` itself (row and column
#' means, the interaction as the residual), asserts these statements, and also
#' estimates the GCA of the pool-A lines against only `r cfg$n_tester` of the pool-B
#' lines as testers.
#' 
## -----------------------------------------------------------------------------
#| label: response-gca-additive
nA <- nrow(U); nB <- nrow(V)
GV <- matrix(gv, nA, nB)                       # ped varies pool A fastest
a_i <- drop(U %*% sim$beta) / 2                # a_i = sum_k beta_k u_ik / 2
b_j <- drop(V %*% sim$beta) / 2
gca_A_add <- rowMeans(GV) - mean(GV)           # GCA of A lines against all of pool B
gca_B_add <- colMeans(GV) - mean(GV)
sca_add   <- GV - mean(GV) - outer(gca_A_add, gca_B_add, "+")
tester    <- seq_len(cfg$n_tester)             # a small tester set from pool B
gca_A_sub <- rowMeans(GV[, tester]) - mean(GV[, tester])
dev_a_b   <- dev_rel(GV, outer(a_i, b_j, "+"))
dev_gca   <- dev_rel(c(gca_A_add, gca_B_add), c(a_i - mean(a_i), b_j - mean(b_j)))
dev_sca0  <- dev_rel(sca_add, 0)
dev_vadd  <- dev_rel(var(gv), var(rep(gca_A_add, times = nB)) +
                              var(rep(gca_B_add, each  = nA)))
dev_tstr  <- dev_rel(gca_A_sub, gca_A_add)
stopifnot(c(dev_a_b, dev_gca, dev_sca0, dev_vadd, dev_tstr) < tol_exact)

#' 
#' Deviations (tolerance `r fmt_sci(tol_exact, 1)`): $\mathrm{gv}_{ij}$ against the
#' sum of the two parental terms, `r fmt_sci(dev_a_b)`; GCAs against those terms
#' centred on their means, `r fmt_sci(dev_gca)`; largest $|s_{ij}|$,
#' `r fmt_sci(dev_sca0)`; $\operatorname{Var}(\mathrm{gv}) = \operatorname{Var}(g^A_i) +
#' \operatorname{Var}(g^B_j)$, `r fmt_sci(dev_vadd)`, both sides being
#' `r fmt(var(gv), 4)`; GCA of the pool-A lines against `r length(tester)` testers
#' instead of all `r nB`, `r fmt_sci(dev_tstr)`.
#' 
#' *With dominance* ($d_k \not\equiv 0$): the dominance part of a pool-A line's GCA
#' is an average effect of substitution evaluated at the allele frequencies
#' $\bar v_k$ among the **testers** (@sec-hybrid-programme), which equal pool B's
#' $p_{Bk}$ only when the testers are all the lines of pool B; pool-B lines are
#' treated in the same way against pool-A testers. Combining ability is then a
#' property of a line against a tester set, not of the line alone, and an SCA
#' component appears. @sec-heterosis-gca-sca derives and checks the split for the
#' heterosis of a cross against all the lines of the opposite pool (@eq-het-gca-sca);
#' this chapter does not recompute it.
#' 
#' ## What `weights = NULL` is assuming {#sec-response-weights}
#' 
#' `stage2_select()` defaults (`weights = NULL`) to equal weight on every trait, and
#' every chapter of this book including @sec-case-study takes that default. The
#' criteria it weights are the trait columns of `hybrids`, passed to `build_ctx()`
#' as `traits`; write $\xi_j$ for the column of trait $j$. `build_ctx()` standardises
#' each column before weighting, so the default index is, up to a positive affine
#' transformation that does not change the ranking,
#' 
#' $$\sum_j \xi_j / \operatorname{sd}(\xi_j),$$ {#eq-response-default-index}
#' 
#' with $\operatorname{sd}$ the sample standard deviation over the candidates passed
#' in. Three assumptions are in @eq-response-default-index.
#' 
#' 1. *Direction.* Equal positive weights treat every trait as higher-is-better.
#'    Nothing checks it; a lower-is-better trait needs the sign of its column
#'    reversed, or a negative entry in `weights`.
#' 2. *What the columns are.* The stage-1 contract documents them as *predicted*
#'    trait values $\hat{\mathbf{g}}$ of the hybrids (`stage1_build()`,
#'    `build_ctx()`) and does not check that they are. The AlphaSimR route of this
#'    book passes phenotypes: `alphasimr_to_stage1()` hands over `hybrid_pop@pheno`
#'    as the trait columns, and Step 8 of @sec-alphasimr runs the default on them.
#' 3. *Economic weights.* In trait units the default is the index
#'    $\mathbf{a}'\boldsymbol\xi$ with $a_j = 1/\operatorname{sd}(\xi_j)$, $a_j$ being
#'    element $j$ of the vector $\mathbf{a}$ of economic weights: one standard
#'    deviation of the criterion is worth the same in every trait. It is a choice,
#'    not a neutral one, and it changes with the candidate set through
#'    $\operatorname{sd}(\xi_j)$.
#' 
#' Whether $\mathbf{a}'\boldsymbol\xi$ is the best index for those $\mathbf{a}$
#' is a separate question, and the answer depends on what $\boldsymbol\xi$ is.
#' Let $W = \mathbf{a}'\mathbf{g}$ be the aggregate genotype (the breeding
#' objective), with $\mathbf{g}$ the vector of the traits' genetic values (one
#' entry per trait; not a vector over individuals). The weights $\mathbf{b}$ on a
#' vector of criteria $\boldsymbol\xi$ that maximise the correlation between
#' $\mathbf{b}'\boldsymbol\xi$ and $W$ are
#' $\operatorname{Var}(\boldsymbol\xi)^{-1}\operatorname{Cov}(\boldsymbol\xi, \mathbf{g}')\,\mathbf{a}$.
#' Let $\boldsymbol\xi = \hat{\mathbf{g}}$ be the multi-trait best linear predictor
#' (BLP) of $\mathbf{g}$ from the records, with means and covariance matrices known.
#' Its prediction error
#' $\mathbf{g} - \hat{\mathbf{g}}$ is uncorrelated with every linear function of the
#' records: with records $\mathbf{y}$ and genetic values $\mathbf{g}$ of mean zero and
#' $\hat{\mathbf{g}} = \operatorname{Cov}(\mathbf{g}, \mathbf{y}')
#' \operatorname{Var}(\mathbf{y})^{-1}\mathbf{y}$, the covariance of $\mathbf{y}$ with
#' $(\mathbf{g} - \hat{\mathbf{g}})'$ is
#' $\operatorname{Cov}(\mathbf{y}, \mathbf{g}') -
#' \operatorname{Var}(\mathbf{y})\operatorname{Var}(\mathbf{y})^{-1}
#' \operatorname{Cov}(\mathbf{y}, \mathbf{g}') = \mathbf{0}$. It is therefore
#' uncorrelated with $\hat{\mathbf{g}}$ itself, so
#' $\operatorname{Cov}(\hat{\mathbf{g}}, \mathbf{g}') = \operatorname{Var}(\hat{\mathbf{g}})$
#' and, $\operatorname{Var}(\hat{\mathbf{g}})$ being invertible,
#' $\mathbf{b} = \mathbf{a}$: weighting these predictions by the economic weights is
#' the optimum, not a departure from it. The argument does not cover best linear
#' unbiased prediction (BLUP) with estimated fixed effects, nor estimated covariance
#' matrices: the property is not shown here for either. $\mathbf{b} = \mathbf{a}$
#' fails in general for predictors that are not joint over the traits, such as
#' single-trait predictions of genetically correlated traits.
#' 
#' When $\boldsymbol\xi$ is instead the vector of phenotypic records $\mathbf{y} = \mathbf{g} + \mathbf{e}$, $\mathbf{e}$
#' independent of $\mathbf{g}$, with $\operatorname{Var}(\mathbf{y}) = \boldsymbol\Sigma_P$ and
#' $\operatorname{Cov}(\mathbf{y}, \mathbf{g}') = \boldsymbol\Sigma_G$, the same
#' expression is the Smith-Hazel index [@smith1936; @hazel1943] (the two papers
#' were not read for this book: the expression is checked here by algebra and by the
#' chunk on the predicted index below, not against them, and the matrix notation is modern, not
#' theirs), displayed in @eq-response-smith-hazel:
#' 
#' $$\mathbf{b} \;=\; \boldsymbol\Sigma_P^{-1}\boldsymbol\Sigma_G\mathbf{a},$$ {#eq-response-smith-hazel}
#' 
#' with $\boldsymbol\Sigma_P$ and $\boldsymbol\Sigma_G$ the phenotypic and genetic
#' covariance matrices of the traits (`P` and `G` in the code; $\boldsymbol\Sigma_G$ is
#' not the relationship matrix $\mathbf{G}$) and $\mathbf{a}$ the economic weights. @tbl-response-smith-hazel
#' evaluates @eq-response-smith-hazel for a two-trait example. The example assigns
#' the economic weight $+1$ to both traits, so its second trait, labelled moisture,
#' counts as higher-is-better; for grain moisture at harvest in maize the sign would
#' be negative, and the example is an algebraic illustration, not a maize index.
#' 
## -----------------------------------------------------------------------------
P <- matrix(c(4.0, 1.2, 1.2, 1.0), 2)      # phenotypic covariance
G <- matrix(c(2.0, 0.3, 0.3, 0.3), 2)      # genetic covariance
a <- c(1, 1)                               # equal economic weight
stopifnot(all(eigen(G, only.values = TRUE)$values > 0),      # G is a covariance
          all(eigen(P - G, only.values = TRUE)$values > 0))  # so is P - G

#' 
## -----------------------------------------------------------------------------
#| include: false
cap_sh <- sprintf("Smith-Hazel index weights (@eq-response-smith-hazel) for an illustrative two-trait example with equal economic weights. Phenotypic covariance $\\boldsymbol\\Sigma_P$: variances %.1f and %.1f, covariance %.1f; genetic covariance $\\boldsymbol\\Sigma_G$: variances %.1f and %.1f, covariance %.1f. Values are invented for illustration, not estimated; the economic weight +1 on the second trait, labelled moisture, treats it as higher-is-better, which is the wrong sign for grain moisture at harvest in maize.", P[1, 1], P[2, 2], P[1, 2], G[1, 1], G[2, 2], G[1, 2])

#' 
## -----------------------------------------------------------------------------
#| label: tbl-response-smith-hazel
#| tbl-cap: !expr cap_sh
fmt(data.frame(trait = c("yield", "moisture"),
               `economic weight` = a,
               `Smith-Hazel weight` = index_smith_hazel(P, G, a),
               check.names = FALSE), 3)

#' 
#' Equal economic weights do **not** give equal index weights on phenotypes here.
#' $\mathbf{b}$ is proportional to $\mathbf{a}$ if and only if $\mathbf{a}$ is an
#' eigenvector of $\boldsymbol\Sigma_P^{-1}\boldsymbol\Sigma_G$. A sufficient condition is
#' $\boldsymbol\Sigma_G = c\,\boldsymbol\Sigma_P$ -- every trait with heritability $c$ and genetic
#' correlations equal to the phenotypic ones -- which requires neither equal
#' variances nor uncorrelated traits.
#' 
## -----------------------------------------------------------------------------
#| label: response-sh-proportional
b_sh <- index_smith_hazel(P, G, a)
stopifnot(!isTRUE(all.equal(b_sh / b_sh[1], a / a[1])))     # b not proportional to a
dev_prop <- dev_rel(index_smith_hazel(P, cfg$c_prop * P, a), cfg$c_prop * a)
# BLP of g from one record per trait (known means, covariances): ghat = G P^-1 y.
K <- G %*% solve(P)
dev_blup1 <- dev_rel(drop(solve(K %*% P %*% t(K), K %*% G) %*% a), a)
dev_blup2 <- dev_rel(drop(t(K) %*% a), b_sh)
stopifnot(c(dev_prop, dev_blup1, dev_blup2) < tol_exact)

#' 
#' The first statement is the sufficient condition, checked for
#' $\boldsymbol\Sigma_G = `r cfg$c_prop`\,\boldsymbol\Sigma_P$ (deviation of $\mathbf{b}$ from
#' $`r cfg$c_prop`\,\mathbf{a}$: `r fmt_sci(dev_prop)`; tolerance `r fmt_sci(tol_exact, 1)`).
#' The chunk also checks the two statements that tie the phenotypic and the
#' predicted index together, for the best linear predictor from one record per trait
#' with known means and covariances, $\hat{\mathbf{g}} = \boldsymbol\Sigma_G\boldsymbol\Sigma_P^{-1}\mathbf{y}$:
#' $\operatorname{Var}(\hat{\mathbf{g}})^{-1}\operatorname{Cov}(\hat{\mathbf{g}},
#' \mathbf{g}')\,\mathbf{a} = \mathbf{a}$, and $\mathbf{a}'\hat{\mathbf{g}}$ is the
#' Smith-Hazel index $\mathbf{b}'\mathbf{y}$ of @tbl-response-smith-hazel. Their
#' deviations are `r fmt_sci(dev_blup1)` and `r fmt_sci(dev_blup2)`. The gap between
#' $\mathbf{b}$ and $\mathbf{a}$ in that table is thus a property of an index on
#' records. It does not arise when the criteria are this predictor. It does bear on
#' `weights = NULL` when the columns are phenotypes, as on the AlphaSimR route: the
#' default is then an index on records with $b_j = 1/\operatorname{sd}(y_j)$, element
#' $j$ of $\mathbf{b}$.
#' 
#' For the joint best linear predictor, with known means and covariance
#' matrices, $\mathbf{b} = \mathbf{a}$ holds for any fixed $\mathbf{a}$ and so says
#' nothing in favour of the particular $\mathbf{a}$ of the default. For that
#' predictor the content of the default $\mathbf{a}$ depends on prediction accuracy:
#' $\operatorname{Var}(\hat g_j) = r_j^2\sigma^2_{g_j}$, with $r_j$ the correlation of
#' $\hat g_j$ with $g_j$ and $\sigma_{g_j}$ the genetic standard deviation of trait
#' $j$. The population counterpart of the default is therefore
#' $a_j = 1/(r_j\sigma_{g_j})$: at a given $\sigma_{g_j}$, the economic weight implied
#' per genetic unit of a trait rises as the accuracy for that trait falls. The next
#' chunk evaluates it on the matrices of the same illustrative example.
#' 
## -----------------------------------------------------------------------------
#| label: response-default-weights
V_hat <- K %*% P %*% t(K)                                # Var(ghat)
r_acc <- diag(K %*% G) / sqrt(diag(V_hat) * diag(G))     # corr(ghat_j, g_j)
a_def <- 1 / sqrt(diag(V_hat))                           # 1 / sd(ghat_j)
dev_def <- dev_rel(a_def, 1 / (r_acc * sqrt(diag(G))))
stopifnot(dev_def < tol_exact, r_acc < 1)

#' 
#' For yield and moisture in that order, the accuracies are `r fmt(r_acc[1], 3)` and
#' `r fmt(r_acc[2], 3)`, the implied weights $1/\operatorname{sd}(\hat g_j)$ are
#' `r fmt(a_def[1], 3)` and `r fmt(a_def[2], 3)`, and the weights
#' $1/\sigma_{g_j}$ that exact prediction ($r_j = 1$) would give are
#' `r fmt(1 / sqrt(G[1, 1]), 3)` and `r fmt(1 / sqrt(G[2, 2]), 3)` (deviation of the
#' identity `r fmt_sci(dev_def)`). These are population values for invented
#' matrices. This chapter tests the default weighting against no real breeding
#' objective, and does not test whether the predictions used elsewhere in the book
#' behave as this joint predictor.
#' 
#' ## The $\alpha$ constraint beside the restricted index
#' 
#' @sec-ocs argues that a diversity *budget* is approvable where a weighted sum is
#' not: a breeding committee can approve a statement that the loss of diversity
#' will be no more than a stated fraction, and cannot approve a price of $\lambda$
#' index units per unit of diversity.
#' 
#' That is an argument about decision-making. The constrained form also has two
#' earlier lineages, reported here with what was and was not read.
#' 
#' **Constraining a group coancestry while maximising gain.** In optimum
#' contribution selection, as set out in the Methods of @meuwissen2020, the genetic
#' level of the selected parents $\bar g = \mathbf{c}'\hat{\mathbf{g}}$ is
#' maximised over the vector of contributions $\mathbf{c}$, with the rate of
#' inbreeding constrained through the group coancestry of the selected parents,
#' $K = \tfrac12\mathbf{c}'\boldsymbol\Gamma\mathbf{c}$, where $\boldsymbol\Gamma$ is
#' the relationship matrix chosen for managing diversity (written $\mathbf{G}$ in the
#' paper; here $\mathbf{G}$ is kept for the VanRaden matrix); that paper compares
#' several, among them molecular ones ($\mathbf{G}_{0.5}$ and VanRaden's). Its Introduction
#' credits @meuwissen1997 with optimum contribution selection that maximises gain
#' for a given rate of inbreeding; the 1997 paper itself was not read for this book.
#' The paper gives no formula for $\mathbf{G}_{0.5}$; @sec-coancestry derives one
#' (@eq-g05), from which, for contributions summing to one, the group coancestry of
#' the molecular matrix $\mathbf{f}$ behind $\theta_S$ is an affine function of the
#' $\mathbf{G}_{0.5}$ group coancestry, so the two order selections identically. So restricting a group coancestry while maximising gain
#' is not this book's contribution. What the book adds, as far as the sources read
#' here go, is stated in the text of @sec-baseline and @sec-ocs (a budget measured
#' against random subsets of the same size, applied to hybrids of two pools); this
#' chapter has not checked that against the wider literature.
#' 
#' **Restricted selection indices.** @kempthorne1959 pose, for selection indices,
#' the problem of maximising progress in an aggregate genotype subject to no expected
#' change in specified linear functions of the genetic values. The problem statement
#' was read in the full text by the reference check of @sec-ocs; their solution was
#' not read for this book, so whether it takes the form of @eq-response-restricted is not verified here.
#' The matrix form is the book's own statement, as used by `index_restricted()` (not
#' claimed to be their notation), with $\mathbf{Q}$ the $n_t \times n_r$ matrix of
#' restricted directions for $n_t$ traits and $n_r$ restrictions (argument `R` of the
#' function; $R$ is the response in this chapter) and
#' $\boldsymbol\Sigma_P$, $\boldsymbol\Sigma_G$, $\mathbf{a}$ as in
#' @eq-response-smith-hazel:
#' 
#' $$\mathbf{b} \;=\; \boldsymbol\Sigma_P^{-1}\left[\boldsymbol\Sigma_G\mathbf{a} - \mathbf{C}
#' (\mathbf{C}'\boldsymbol\Sigma_P^{-1}\mathbf{C})^{-1}\mathbf{C}'\boldsymbol\Sigma_P^{-1}
#' \boldsymbol\Sigma_G\mathbf{a}\right], \qquad \mathbf{C} = \boldsymbol\Sigma_G\mathbf{Q}$$ {#eq-response-restricted}
#' 
#' By direct substitution $\mathbf{C}'\mathbf{b} = \mathbf{0}$, that is
#' $\mathbf{Q}'\boldsymbol\Sigma_G\mathbf{b} = \mathbf{0}$. The chunk below checks
#' it for a two-trait example, and that is all that is checked: the derivation of
#' @eq-response-restricted as the maximiser is not given here.
#' 
#' In the example of @tbl-response-smith-hazel, with the restriction on moisture, the
#' covariance of the restricted index with moisture is zero
#' (@eq-response-restricted); that of the Smith-Hazel index need not be. The expected gain in moisture per round of
#' selection with intensity $i$ is
#' 
#' $$i\,\operatorname{Cov}(\mathbf{b}'\mathbf{y},
#' \text{moisture})/\sqrt{\mathbf{b}'\boldsymbol\Sigma_P\mathbf{b}}$$ {#eq-response-expected-gain}
#' 
#' (the slope of the
#' regression of the genetic value on the index times the selection differential
#' $i\,\operatorname{sd}(\mathbf{b}'\mathbf{y})$), so it is zero exactly when the
#' covariance is. That is a statement about an **expectation**: it holds for known
#' $\boldsymbol\Sigma_P$ and $\boldsymbol\Sigma_G$ and a linear regression of
#' genetic value on the index, and the realised change of the restricted trait in a
#' finite selected sample, or with estimated covariance matrices, is not zero.
#' 
#' @tbl-response-restricted compares the restricted index with the unrestricted
#' index of @tbl-response-smith-hazel when moisture is held at zero.
#' 
## -----------------------------------------------------------------------------
#| include: false
cap_restr <- sprintf("Unrestricted (Smith-Hazel, @eq-response-smith-hazel) and restricted (@eq-response-restricted) index weights for the two-trait example of @tbl-response-smith-hazel, with the restriction on moisture ($\\mathbf{Q} = (0, 1)'$). Covariance row: $\\mathbf{Q}'\\boldsymbol\\Sigma_G\\mathbf{b}$, the covariance of the index $\\mathbf{b}'\\mathbf{y}$ with moisture; it depends on the scale of $\\mathbf{b}$ and is not a gain. Last three rows: expected gain per round in moisture, $i\\\\,\\mathbf{Q}'\\boldsymbol\\Sigma_G\\mathbf{b}/\\sqrt{\\mathbf{b}'\\boldsymbol\\Sigma_P\\mathbf{b}}$, in yield (the same expression with $(1, 0)'$ for $\\mathbf{Q}$) and in the aggregate genotype $\\mathbf{a}'\\mathbf{g}$ (with $\\mathbf{a}$ for $\\mathbf{Q}$), at the normal-theory intensity $i = %.3f$ of the top %d of %d (the selected fraction of @tbl-response-breeders), in trait units.", i_norm, cfg$n_sel, N_hyb)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-response-restricted
#| tbl-cap: !expr cap_restr
Q  <- cbind(c(0, 1))                       # hold moisture at zero gain
b_r <- index_restricted(P, G, a, Q)
b_u <- index_smith_hazel(P, G, a)
cov_m <- c(drop(crossprod(Q, G %*% b_u)), drop(crossprod(Q, G %*% b_r)))
sd_I  <- sqrt(c(drop(b_u %*% P %*% b_u), drop(b_r %*% P %*% b_r)))   # sd of b'y
gain_m <- i_norm * cov_m / sd_I           # expected gain in moisture per round
gain_y <- i_norm * drop(G[1, ] %*% cbind(b_u, b_r)) / sd_I          # in yield
gain_W <- a[1] * gain_y + a[2] * gain_m                             # in a'g
# restricted: zero in expectation, to the tolerance; Smith-Hazel: clearly not;
# and the restriction costs aggregate gain
stopifnot(abs(cov_m[2]) < tol_exact, abs(gain_m[2]) < tol_exact, gain_m[1] > 0,
          gain_W[2] < gain_W[1])
# here G[2, 1] = G[2, 2], so the constraint alone gives b proportional to (1, -1),
# also for other economic weights and another phenotypic covariance
b_alt <- index_restricted(diag(c(3, 2)) + G, G, c(7, -3), Q)
stopifnot(G[2, 1] == G[2, 2],
          dev_rel(c(b_r[2], b_alt[2]), -c(b_r[1], b_alt[1])) < tol_exact)

fmt(data.frame(
  quantity = c("weight on yield", "weight on moisture",
               "covariance of index with moisture",
               "expected gain in moisture per round",
               "expected gain in yield per round",
               "expected gain in the aggregate genotype per round"),
  `Smith-Hazel` = c(b_u, cov_m[1], gain_m[1], gain_y[1], gain_W[1]),
  restricted    = c(b_r, cov_m[2], gain_m[2], gain_y[2], gain_W[2]),
  check.names = FALSE), 4)

#' 
#' Zero here is exact to the tolerance of the setup: the restricted index has
#' covariance `r fmt_sci(abs(cov_m[2]))` and expected gain `r fmt_sci(abs(gain_m[2]))`
#' (tolerance `r fmt_sci(tol_exact, 1)`), against `r fmt(gain_m[1], 3)` for the
#' Smith-Hazel index. As a check of the expected-gain formula,
#' @eq-response-expected-gain, a literal
#' Monte Carlo selection on traits drawn from the two covariance matrices
#' ($\mathbf{g} \sim N(\mathbf{0}, \boldsymbol\Sigma_G)$,
#' $\mathbf{y} = \mathbf{g} + \mathbf{e}$,
#' $\mathbf{e} \sim N(\mathbf{0}, \boldsymbol\Sigma_P - \boldsymbol\Sigma_G)$) selects
#' the top fraction on each index.
#' 
## -----------------------------------------------------------------------------
#| label: response-gain-oracle
set.seed(cfg$seed_gain)
n_mc_gain <- 4e5
gm <- matrix(rnorm(2 * n_mc_gain), ncol = 2) %*% chol(G)
ym <- gm + matrix(rnorm(2 * n_mc_gain), ncol = 2) %*% chol(P - G)
mc_gain <- mc_se <- numeric(2)
for (k in 1:2) {
  Ik  <- drop(ym %*% list(b_u, b_r)[[k]])
  top <- Ik >= quantile(Ik, 1 - cfg$n_sel / N_hyb)
  mc_gain[k] <- mean(gm[top, 2])
  mc_se[k]   <- sd(gm[top, 2]) / sqrt(sum(top))
}
# false-alarm probability 2 * pnorm(-k_mc) per index
stopifnot(abs(mc_gain - gain_m) < cfg$k_mc * mc_se)

#' 
#' Monte Carlo against formula, in trait units (`r format(n_mc_gain, scientific = FALSE)`
#' draws; the Monte Carlo s.e. is the s.d. of the selected moisture values over the
#' square root of their count): Smith-Hazel `r fmt(mc_gain[1], 3)`
#' (s.e. `r fmt(mc_se[1], 3)`) against `r fmt(gain_m[1], 3)`; restricted
#' `r fmt(mc_gain[2], 3)` (s.e. `r fmt(mc_se[2], 3)`) against zero. Both lie
#' within the `r cfg$k_mc` s.e. the chunk asserts.
#' 
#' What the example can test is limited. With two traits and one restriction the
#' constraint alone, $\mathbf{Q}'\boldsymbol\Sigma_G\mathbf{b} =$
#' `r G[2, 1]` $b_1 +$ `r G[2, 2]` $b_2 = 0$, fixes $\mathbf{b}$ to be proportional to
#' $(1, -1)'$ whatever $\mathbf{a}$ and $\boldsymbol\Sigma_P$ are.
#' @tbl-response-restricted and the
#' Monte Carlo therefore test the constraint and @eq-response-expected-gain, not
#' @eq-response-restricted as a maximiser. The restriction has a price, again in
#' expectation at the same intensity: the gain in the aggregate genotype,
#' $i\,\mathbf{a}'\boldsymbol\Sigma_G\mathbf{b}/\sqrt{\mathbf{b}'\boldsymbol\Sigma_P\mathbf{b}}$,
#' is `r fmt(gain_W[1], 3)` for the Smith-Hazel index and
#' `r fmt(gain_W[2], 3)` for the restricted one, while the
#' expected gain in yield is `r fmt(gain_y[1], 3)` and
#' `r fmt(gain_y[2], 3)` (@tbl-response-restricted). A comparison of constraining
#' with pricing turns on that cost, and these values belong to the invented matrices
#' and weights only.
#' 
#' Four differences keep the restricted index from being the $\alpha$ constraint, or
#' a proof of it.
#' 
#' 1. *Form.* The restriction is an equality, linear in the index weights, with a
#'    closed form (@eq-response-restricted) under the stated assumptions. The $\alpha$ constraint is an
#'    inequality, $\alpha(S) \le \alpha_{\max}$, on the loss of gene diversity of a
#'    selected set $S$ relative to the mean over random subsets of the same size
#'    (@sec-baseline); $\theta_S$ is a quadratic form in the contributions of a
#'    discrete selection, which the book solves by search (@sec-ocs), not by a
#'    closed form.
#' 2. *Expectation against realisation.* The restricted index fixes an expected gain.
#'    $\alpha(S)$ is a deterministic function of the selected set, so whether a
#'    realised set respects the budget can be checked on the set itself
#'    (`alpha_loss()`), given the reference value it is measured against. The book's
#'    search does not guarantee that it does: it prices an overshoot by a linear
#'    penalty, and a returned plan can violate the budget by a small amount
#'    (@sec-combinatorial).
#' 3. *Which quantity is restricted.* The budget acts on $GD_T = 1 - \theta_S$ of the
#'    selected set, which contains the between-pool term $GD_{BS}$ as well as
#'    $GD_{WS}$. For an additive trait over a complete factorial $GD_{BS}$ does not
#'    enter $V_{\text{genic}}$ (@sec-response-genic). The selected set is not a
#'    complete factorial (@eq-response-subset-var): the statement reaches the budget
#'    through the factorial of the next cycle, under the recycling rule of
#'    `run_cycles()`, with pool frequencies equal in expectation to those weighted by
#'    usage in $S$. Under these conditions the budgeted total protects genic variance
#'    only through $GD_{WS}$, as item 3 of the Preface also notes. This is a
#'    statement about genic variance, not about response, and it is not established
#'    with dominance.
#' 4. *Equality against inequality.* What changes when the equality becomes an
#'    inequality is not worked out in this chapter, and @sec-ocs does not work it out
#'    either: it states the constraint as $\alpha \le \alpha_{\max}$ (bounded
#'    relative to a resampling baseline, not held at zero) and notes that a budget
#'    $\alpha_{\max} \ge \alpha_{\text{trunc}}$, the loss of pure truncation
#'    selection, restricts nothing; $\alpha_{\text{trunc}}$ is not the largest loss a
#'    set of that size can reach.
#' 
#' ::: {.callout-note}
#' ## What the lineage does and does not show
#' 
#' Constraining rather than pricing is not specific to this book: the restricted
#' selection index for a trait [@kempthorne1959, problem statement read, solution
#' not] and optimum contribution selection with a bound on a group coancestry
#' [@meuwissen2020, whose optimum-contribution paragraph and Introduction were
#' read; @meuwissen1997, reported through it] both have that form. The
#' $\alpha$ constraint is closest to the second, and the four listed differences
#' are why neither is a proof that it is the right constraint; whether to prefer a
#' budget to a price remains the argument of @sec-ocs.
#' :::
#' 
#' ## Where this connects
#' 
#' @sec-genomic-era and @sec-catalogue report the frequency-based metrics whose link
#' to genic variance this chapter limited, for an additive trait over the complete
#' factorial, to the within-pool part
#' (@eq-response-hybrid-var); neither computes $V_{\text{genic}}$.
#' @sec-genomic-prediction measures a prediction accuracy for a different object
#' from the $r$ here, which this chapter constructs as the correlation between the
#' index and the true genetic value, set by $h^2 =$ `r cfg$h2`; Finding 5
#' (@sec-choosing-error) shows what happens when accuracy is assumed rather than
#' measured.
#' @sec-ocs states the $\alpha$ constraint as an inequality and sets the budget; it
#' does not derive the constraint from the restricted index, and nothing here does.
#' @sec-limits tests whether selection builds the covariance term of
#' @eq-response-ld, against a random-selection control: it finds a negative term
#' against that control, larger in early cycles on the index scale, with that sign
#' and that early excess replicated, for the unconstrained against the random arm, on
#' twenty further draws. It does not establish that the term decays (no trend of its
#' size relative to the genic variance is detected over cycles 1 to 8, and a decay to
#' zero is not excluded), and it does not establish whether this loss of usable
#' variance costs more or less than the permanent change of allele frequencies that
#' the $\alpha$ constraint manages, nor whether the variance deficit lowers the
#' response.
#' @sec-heterosis completes the Foundations part with the
#' dominance side of the hybrid value; the Simulation part then opens with
#' @sec-simulating-crosses, which builds step by step the lines and hybrids with
#' `simulate_lines()` and `simulate_data()`, and states what `simulate_pools()`,
#' which drew the data here in one call, shares with them.
