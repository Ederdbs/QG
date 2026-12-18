#' # Optimal contributions and the $\alpha$ constraint {#sec-ocs}
#' 
# 09-optimal-contributions -- standalone script of the chapter 09-optimal-contributions.qmd
# Book: https://ederdbs.github.io/QG/09-optimal-contributions.html
#
# Reproduces every analysis of the chapter, in order; the chapter text is kept
# as comments (#') so the script reads as the chapter does.
#
# Requirements: R >= 4.1 and the 'hybdiv' package (this repository's root):
#   install.packages('remotes'); remotes::install_github('Ederdbs/QG')
# It also calls 'knitr', 'quadprog': install.packages(c('knitr', 'quadprog'))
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

#' 
#' @sec-choosing-recommendation recommends putting the proportional loss of gene
#' diversity $\alpha$ (computed on lines) and the effective number of parent lines
#' $N_{e,\text{par}}$ (@eq-catalogue-ne-par) into the optimiser and keeping the expensive
#' metrics for validation. This chapter states the $\alpha$ half of that problem, a
#' budget on $\alpha$; $N_{e,\text{par}}$ is a second restriction that is neither in
#' @eq-ocs-problem nor in the fitness printed in @sec-ocs-constraint (the end of
#' @sec-ocs-qp says where it enters). The chapter places the budget in the
#' optimal-contribution selection (OCS) literature and says what the continuous
#' relaxation of the problem does and does not bound. $\alpha$ is the relative loss
#' of gene diversity of @eq-catalogue-alpha (defined in @sec-baseline),
#' 
#' $$\alpha(S) \;=\; \frac{GD_{\text{ref}} - GD_S}{GD_{\text{ref}}}, \qquad
#'   GD_S = 1 - \theta_S, \qquad
#'   \theta_S = \frac{1}{n^2}\sum_{i, j \in S} f_{ij},$$ {#eq-ocs-alpha}
#' 
#' with $S$ a set of $n$ hybrids, $f_{ij}$ the molecular coancestry of hybrids $i$
#' and $j$, $\theta_S = \mathbf{c}'\mathbf{f}\mathbf{c}$ for the contribution vector
#' $c_i = 1/n$ on $S$ (`theta_group()`), and $GD_{\text{ref}}$ the mean $GD$ of
#' random subsets of size $n$ (`gd_ref`, from `null_distribution()`). The
#' multi-trait index $u_i$ is `ctx$index`, the known-marker-effects index of
#' @sec-simulating-crosses. A real programme replaces it by a prediction.
#' @sec-genomic-prediction fits one trait, hands that single column to
#' `stage1_build()` (the multi-trait fit and the index step are not run there) and
#' reports cross-validation accuracies on one simulated population, saying of its CV0
#' (neither parent in the training set) figure that it is not a forecast for a real programme. This chapter uses no
#' prediction (assumption 3).
#' 
#' ## What this chapter assumes {#sec-ocs-assumptions}
#' 
#' Each item is a restriction on every number below, not a remark.
#' 
#' 1. **Inbred parent lines** (A2 of @sec-era-programme). Then $\mathbf{f}$ over hybrids
#'    is a function of the line matrix $\mathbf{f}^L$ (@sec-collapse).
#' 2. **No dominance, an additive index** (A7 of @sec-era-programme). $\theta$, $GD$ and $\alpha$ are
#'    functions of allele frequencies alone, and $u_i$ is additive.
#' 3. **The index is the truth.** Every value of $\bar u_S$ below is computed on
#'    `ctx$index`, not on a prediction. For an exact optimiser, the true index of the
#'    plan it finds on the truth is at least the true index of the plan it finds on
#'    predictions, so the values here are an upper limit on what selection on predicted
#'    values delivers (@sec-choosing-error); the plans of this chapter come from
#'    heuristics, and the statement is not extended to them.
#' 4. **The marker panel is the causal set** (A5 of @sec-era-programme), in every
#'    section except the panel sensitivity, where only $\mathbf{f}$ follows the panel
#'    and the index does not (stated there).
#' 5. **The constraint pins one lens.** $\theta$, $GD$ and $\alpha$ are the
#'    homozygosity lens; $F_{\text{drift}}$, the lens anchored on the frozen frequencies
#'    `ctx$p0`, is not pinned by $\alpha$ (@sec-genomic-era). With inbred parents
#'    $\alpha$ acts on the total $GD_T$, which contains the between-pool term $GD_{BS}$,
#'    monitored in this book and not a target (@tbl-keystone), so a budget on
#'    $\alpha$ does not isolate the within-pool loss (@sec-response-genic).
#' 6. **Scale.** The teaching scale (A8 of @sec-era-programme): 25 + 25 lines, 2000 markers,
#'    $N =$ `r ctx$N` hybrids, $n =$ `r n_sel`, simulation seed 1, one founder draw,
#'    except where a sentence says otherwise.
#' 
#' ## Constraint, not a weighted sum {#sec-ocs-constraint}
#' 
#' With $\mathbf{u}$ the multi-trait index and $S$ the selected set of size $n$ (`n_sel`):
#' 
#' $$\max_{S,\; |S| = n} \; \bar u_S = \frac{1}{n}\sum_{i \in S} u_i
#'   \qquad \text{subject to} \qquad \alpha(S) \le \alpha_{\max},$$ {#eq-ocs-problem}
#' 
#' where $\alpha_{\max} \in (0, 1)$ is the **budget**: the loss of gene diversity the
#' programme accepts. Because $\alpha(S) \le \alpha_{\max}$ is the same as
#' $\theta_S \le \theta_{\max}$ with
#' 
#' $$\theta_{\max} = 1 - GD_{\text{ref}}\,(1 - \alpha_{\max}),$$ {#eq-ocs-theta-max}
#' 
#' the constraint is a bound on a quadratic form of the contributions.
#' 
#' The common alternative, $\max\; \bar u_S - \lambda\,\theta_S$ with $\lambda \ge 0$,
#' requires calibrating $\lambda$, which has no direct interpretation. The
#' constraint form has an operational meaning: *"I accept losing at most
#' $\alpha_{\max}$ of diversity."* That is a sentence a breeding committee can
#' approve or reject; "diversity is worth $\lambda = 3.7$ index units" is not.
#' 
#' The two are not equivalent for a discrete problem. The optima of the weighted sum
#' over all $\lambda$ lie on the upper concave envelope of the set of pairs
#' $(\theta_S, \bar u_S)$, so a budget that falls between two vertices of that
#' envelope is the optimum of no $\lambda$. The multiplier is not eliminated by the
#' constraint form; it is moved from an input to an output: the budget implies one,
#' and @sec-relaxation reports it. The committee decides the budget;
#' what the budget costs in index is the analyst's to trace (@fig-ocs-frontier), and
#' the exchange rate is read off that trace rather than chosen.
#' 
#' The fitness of `make_fitness()` is printed below. `decode()` (`R/03_de_select.R`,
#' @sec-combinatorial) maps the $n$ continuous keys of the differential-evolution
#' (DE) vector to $n$ distinct hybrids.
#' 
## -----------------------------------------------------------------------------
#| label: ocs-make-fitness
cat(deparse(make_fitness), sep = "\n")

#' 
#' The budget violation is
#' `viol = max(0, alpha - alpha_max)`, the **absolute** excess in units of
#' $\alpha$, and the fitness subtracts `penalty * viol` with `penalty = 1000` from
#' $\bar u_S$. In `make_fitness()` the price per unit of $\alpha$ is the same at every
#' budget, so the price of an overshoot *relative* to the budget is not: a 10% overshoot
#' costs $1000 \times 0.1 \times \alpha_{\max}$ index units (@tbl-ocs-penalty). That
#' is a property of this function and not of the constraint: `make_fitness_fast()`
#' (`R/04_fast_metrics.R`) and the objective of `sel_local_search()` (`ls_objective()`, `R/12_search.R`)
#' divide the excess by the budget, so in them a 10% overshoot costs the same at every
#' budget. The 5% row of the table prices an overshoot of a budget that is inactive,
#' because $\alpha_{\text{trunc}}$ is below it (the chunk asserts that
#' $\alpha_{\text{trunc}}$ lies between the two budgets): it shows the arithmetic of the scaling, not a budget anyone would set. The optional `max_use` term adds, in
#' the same fitness, the number of parent slots used beyond the cap divided by
#' $2n$, where `max_use` is the largest number of the $n$ selected hybrids that may
#' share one line as a parent (a count; defined and enforced in
#' @sec-combinatorial). It defaults to `NULL`, no cap, and is off in this chapter.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-penalty
#| tbl-cap: "Price of a 10% overshoot of the budget in `make_fitness()`, in index units (s.d.). Columns: the budget $\\alpha_{\\max}$; overshoot, $0.1 \\alpha_{\\max}$, an absolute excess of $\\alpha$; price, $1000 \\times$ overshoot. Teaching scale; the chunk first checks `penalty * viol` against `make_fitness()` itself on the truncation plan, at a binding (1%) and an inactive (5%) budget."
tr <- sel_truncation(ctx, n_sel)
null <- null_distribution(ctx, n_sel, B = 400, B_full = 60)   # seed 7 inside
a_tr <- alpha_loss(tr, ctx, null$gd_ref)
fit  <- function(a) make_fitness(ctx, n_sel, a, null$gd_ref)(tr + 0.5)
pen  <- vapply(c(0.01, 0.05), function(a) fit(a) + mean_index(tr, ctx), numeric(1))
stopifnot(isTRUE(all.equal(pen, 1000 * pmax(0, a_tr - c(0.01, 0.05)))),
          a_tr > 0.01, a_tr < 0.05)               # 1% binds, 5% is inactive
ov <- 0.1 * c(0.01, 0.05)
knitr::kable(fmt(data.frame(alpha_max = c(0.01, 0.05), overshoot = ov, price = 1000 * ov), 4),
             col.names = c("$\\alpha_{\\max}$", "overshoot", "price (index s.d.)"))

#' 
#' So the constraint is enforced by a linear penalty, not refused at any price, and
#' `alpha_loss()` of any plan a search returns must be checked: this chapter runs no DE,
#' and @sec-combinatorial, which runs the DE, states that its returned plan is not
#' guaranteed feasible. Whether 1000 per unit of $\alpha$ is a large price is
#' settled against the multiplier of the budget, which @sec-relaxation computes. The
#' bound of @eq-ocs-bound treats the budget as exact.
#' 
#' ### The constrained form is older than this book
#' 
#' @kempthorne1959 pose, for selection indices, the problem of maximising progress
#' in an aggregate genotype subject to no expected change in specified linear
#' functions of the genetic values (the problem statement was read in the full text
#' by the reference check of this chapter; their solution was not read for this
#' book). @sec-response gives the matrix form of that restricted index as the
#' book's own statement, not claimed to be theirs, and lists four differences that
#' keep it from being the $\alpha$ constraint: form (an equality linear in the index
#' weights with a closed form, against an inequality on a quadratic form of a
#' discrete selection solved by search), expectation against realisation, which
#' quantity is restricted (a trait, against $GD_T$), and what the change from
#' equality to inequality does, which that chapter does not work out. The one numerical fact used here is that the restricted index holds its
#' restricted direction at zero to rounding, on the two-trait example of
#' @tbl-response-restricted, with $\boldsymbol\Sigma_P$ the phenotypic and
#' $\boldsymbol\Sigma_G$ the genetic covariance matrix of the traits (`P` and `Sg`
#' in the code), $\mathbf{a}$ the economic weights and $\mathbf{R}$ the restricted
#' direction (moisture):
#' 
## -----------------------------------------------------------------------------
#| label: ocs-restricted-zero
P  <- matrix(c(4.0, 1.2, 1.2, 1.0), 2)      # Sigma_P, as in 02b
Sg <- matrix(c(2.0, 0.3, 0.3, 0.3), 2)      # Sigma_G, as in 02b
a  <- c(1, 1); R <- cbind(c(0, 1))
stopifnot(all(eigen(Sg, only.values = TRUE)$values > 0),     # a covariance
          all(eigen(P - Sg, only.values = TRUE)$values > 0))
cov_R <- c(unrestricted = drop(crossprod(R, Sg %*% index_smith_hazel(P, Sg, a))),
           restricted   = drop(crossprod(R, Sg %*% index_restricted(P, Sg, a, R))))
stopifnot(abs(cov_R[["restricted"]]) < 1e-12, abs(cov_R[["unrestricted"]]) > 0.1)

#' 
#' The covariance of the restricted index with the restricted trait is
#' `r fmt_sci(abs(cov_R[["restricted"]]))`, against `r fmt(cov_R[["unrestricted"]], 3)`
#' for the unrestricted index (the chunk asserts the first is below $10^{-12}$).
#' That is an expectation under known covariance matrices (@sec-response). What is
#' specific to this chapter is the object restricted and the way it is enforced: a
#' loss of molecular gene diversity relative to a resampling baseline, as an
#' inequality, by a penalty in the heuristic and as a constraint in the bound. The
#' rest of the lineage argument, and what it does not show, is in @sec-response.
#' 
#' ## Relation to the standard OCS formulation
#' 
#' @gomezromano2016 write the optimal-contribution problem whose objective is to
#' minimise the loss of genetic diversity (their optimisation problem 1, eq. 1a-1d), for
#' a vector of continuous contributions $\mathbf{c}$, as
#' 
#' $$\text{minimise} \quad \mathbf{c}'\mathbf{f}\,\mathbf{c}
#'   \qquad \text{subject to} \qquad
#'   \mathbf{c}'\mathbf{s} = 0.5,\;\; \mathbf{c}'\mathbf{d} = 0.5,\;\; c_i \ge 0,$$ {#eq-ocs-gr}
#' 
#' with $\mathbf{s}$ and $\mathbf{d}$ the indicators of the two sexes. The paper
#' writes the coancestry matrix chosen for managing diversity $\mathbf{G}$; it is
#' written $\mathbf{f}$ throughout this chapter, including in @eq-ocs-gr-delta below,
#' because $\mathbf{G}$ is the VanRaden relationship matrix of this book (used for
#' prediction only). The form that maximises gain
#' subject to a bound on $\mathbf{c}'\mathbf{f}\mathbf{c}$ is the one @sec-response
#' reports from the Methods of @meuwissen2020 (@meuwissen1997 reported through it
#' and not read for this book), up to the constant $\tfrac12$ in their group
#' coancestry.
#' 
#' @eq-ocs-problem is that constraint form restricted to
#' $c_i \in \{0, 1/n\}$: a fixed number $n$ of candidates contribute equally, none
#' partially, and the bound is set from the random-subset baseline through
#' @eq-ocs-theta-max. The restriction makes the problem combinatorial, which moves
#' the solution method from convex quadratic programming to search. It is not
#' arbitrary: a commercial hybrid programme plants a whole plot of a hybrid or does
#' not plant it.
#' 
#' ::: {.callout-note}
#' ## What the contributions are attached to
#' 
#' Three objects can carry a contribution: an individual, a line, a cross. In this
#' chapter $c_i$ is attached to a **hybrid**, that is, to one $A \times B$ cross
#' (@eq-ocs-problem), and the diversity side of that problem is optimal-contribution
#' selection on lines under three further restrictions (@sec-collapse). The
#' per-sex sum constraint of @eq-ocs-gr becomes, for hybrids of two pools, one sum
#' per pool. "Cross" here is the $A \times B$ hybrid. Assigning contributions to the
#' *within-pool* crosses that make the next generation of lines is the problem named
#' optimal cross selection in the title of @gorjanc2018, cited here for the name only:
#' that paper was not read for this book, and nothing in this chapter rests on its
#' content. The mating-design part (@sec-mating) does not solve that assignment: it
#' treats which $A \times B$ crosses to make and test under a field limit as a
#' sampling problem for estimation, and reviews the literature on the other in one
#' paragraph.
#' :::
#' 
#' ## The continuous relaxation, and what it bounds {#sec-relaxation}
#' 
#' Drop $c_i \in \{0, 1/n\}$ to $0 \le c_i \le 1/n$ with $\sum_i c_i = 1$. For
#' $\lambda \ge 0$ let
#' 
#' $$V(\lambda) \;=\; \max_{\mathbf{c}}\; \mathbf{c}'\mathbf{u} - \lambda\,\mathbf{c}'\mathbf{f}\mathbf{c}
#'   \qquad \text{over} \quad \sum_i c_i = 1,\;\; 0 \le c_i \le 1/n,$$ {#eq-ocs-V}
#' 
#' attained at $\mathbf{c}_\lambda$, with $\bar u_\lambda = \mathbf{c}_\lambda'\mathbf{u}$
#' and $\theta_\lambda = \mathbf{c}_\lambda'\mathbf{f}\mathbf{c}_\lambda$, so that
#' $V(\lambda) = \bar u_\lambda - \lambda\,\theta_\lambda$. `ocs_relaxation()` solves it by
#' projected gradient, with the projection below. The cap $c_i \le 1/n$ keeps the
#' relaxation from putting all weight on the best candidate.
#' 
## -----------------------------------------------------------------------------
#| label: ocs-project
cat(deparse(project_capped_simplex), sep = "\n")

#' 
#' Two statements about $V(\lambda)$ hold and one that looks like them does not.
#' 
#' 1. **No budget ($\lambda = 0$).** $V(0)$ is the mean of the $n$ largest $u_i$, the
#'    truncation plan: the relaxation is exact when there is no constraint.
#' 2. **Weak duality.** The equal-weight vector of any set $S$ with $|S| = n$ is
#'    feasible in @eq-ocs-V, so for every $S$ and every $\lambda \ge 0$
#' 
#'    $$\bar u_S \;\le\; V(\lambda) + \lambda\,\theta_S \;=\; \bar u_\lambda + \lambda\,(\theta_S - \theta_\lambda).$$ {#eq-ocs-weak}
#' 
#'    Hence a relaxation point bounds every discrete plan **at least as diverse**
#'    as itself ($\theta_S \le \theta_\lambda$ gives $\bar u_S \le \bar u_\lambda$). For a
#'    plan with *less* diversity than the point, @eq-ocs-weak is the tangent of
#'    slope $\lambda$ at the point, which rises above the point's height.
#' 3. **What does not follow.** A budget limits $\theta_S$ from above, and a plan
#'    that spends it has $\theta_S$ close to $\theta_{\max}$. For a relaxation point
#'    *inside* the budget ($\theta_\lambda < \theta_{\max}$) such a plan is less
#'    diverse than the point, and its index can exceed the point's height. The
#'    height of "the best relaxation point whose own $\alpha$ falls inside the
#'    budget" is therefore not an upper bound on the constrained problem. The book
#'    once used that construction; @sec-bound shows it falling below a feasible plan.
#' 
#' The valid statement is @eq-ocs-weak evaluated at the budget and minimised over
#' $\lambda$. For every $S$ with $\theta_S \le \theta_{\max}$,
#' 
#' $$\bar u_S \;\le\; \min_{\lambda \ge 0}\,\bigl[\,V(\lambda) + \lambda\,\theta_{\max}\bigr],$$ {#eq-ocs-bound}
#' 
#' and every $\lambda$ gives a valid bound, so a coarse grid of $\lambda$ costs
#' tightness, not validity. By Lagrangian duality for a convex programme (linear
#' objective, $\mathbf{f}$ positive semi-definite, Slater's condition holding when a
#' feasible $\mathbf{c}$ has $\mathbf{c}'\mathbf{f}\mathbf{c} < \theta_{\max}$;
#' @boyd2004, section 5.2.3) the minimum over *all* $\lambda$ equals the optimum of
#' the continuous problem $\max\,\mathbf{c}'\mathbf{u}$ with
#' $\mathbf{c}'\mathbf{f}\mathbf{c} \le \theta_{\max}$ in the same box, the
#' *continuous frontier* at the budget, and taking $\theta_{\max} = \theta_S$ in
#' @eq-ocs-bound shows that a discrete plan lies on or below that frontier at its
#' own $\alpha$. The frontier is concave in the budget, so the chord between two
#' points of a $\lambda$ grid lies below it, and the height of the last grid point
#' inside the budget is below it by an amount that depends on the grid.
#' `ocs_bound()` returns
#' the minimum over a grid (one row per $\lambda$ in @tbl-ocs-relaxation), doubles the number of projected-gradient iterations
#' until that minimum of $V(\lambda) + \lambda\theta_{\max}$ changes by less than a relative
#' `tol = 1e-3`, and carries a `converged` attribute (a stalling criterion on the
#' doubling, not a certificate; the paragraph after @tbl-ocs-relaxation measures what it leaves out); the
#' iteration count that converges at this scale does not
#' at $N = 10{,}000$ (@sec-scaling).
#' 
## -----------------------------------------------------------------------------
#| label: ocs-relaxation-bound
# One call returns the grid of lambda, the converged relaxation points and the bound.
lam_grid <- 10^seq(0, 2.5, by = 1 / 6)           # 16 multipliers, 1 to 316
am <- 0.01                                       # the budget alpha_max
gd <- null$gd_ref
bound <- ocs_bound(ctx, n_sel, am, gd, lambdas = lam_grid)
relax <- attr(bound, "relaxation")               # one row per lambda, converged
a_relax <- (gd - relax[, "GD"]) / gd
theta_max <- 1 - gd * (1 - am)
u_top <- mean(sort(ctx$index, decreasing = TRUE)[seq_len(n_sel)])
r0 <- ocs_relaxation(ctx, n_sel, 0, iters = 50)  # statement 1: lambda = 0
stopifnot(attr(bound, "converged"),
          abs(u_top - mean_index(tr, ctx)) < 1e-12,       # truncation is the top n
          abs(r0[, "index"] - u_top) < 1e-9,              # V(0) = truncation, on any draw
          isTRUE(all.equal(as.numeric(bound),
                           min(relax[, "index"] - relax[, "lambda"] * relax[, "theta"] +
                               relax[, "lambda"] * theta_max))))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-relaxation
#| tbl-cap: "The continuous relaxation, one row per multiplier $\\lambda$ (@eq-ocs-V), from `ocs_bound()` at the 1% budget (`ocs_bound()` doubled its iterations from 4000 until the value moved by less than 0.1%). columns: $\\bar u_\\lambda$ in index s.d.; $\\theta_\\lambda$; $GD_\\lambda = 1 - \\theta_\\lambda$; $\\alpha$ of the point against `gd_ref` from `null_distribution()` ($B$ = 400 random subsets of $n$ = 60, seed 7); last column, $V(\\lambda) + \\lambda\\theta_{\\max}$ of @eq-ocs-bound at $\\alpha_{\\max}$ = 1%. Teaching scale, simulation seed 1. Four decimals."
tab_relax <- cbind(as.data.frame(relax), alpha = a_relax,
                   bound_term = relax[, "index"] - relax[, "lambda"] * relax[, "theta"] +
                                relax[, "lambda"] * theta_max)
knitr::kable(fmt(tab_relax, 4),
             col.names = c("$\\lambda$", "$\\bar u_\\lambda$", "$\\theta_\\lambda$", "$GD_\\lambda$",
                           "$\\alpha$", "$V(\\lambda) + \\lambda\\theta_{\\max}$"))

#' 
#' Statement 1 is checked at $\lambda = 0$: the chunk asserts that
#' `ocs_relaxation()` returns there the mean index of the truncation plan,
#' `r fmt(r0[, "index"], 4)`. The first row of @tbl-ocs-relaxation is $\lambda = 1$, with
#' index `r fmt(relax[1, "index"], 4)`; $\alpha$ then falls as $\lambda$ rises. The last column is the quantity of
#' @eq-ocs-bound at each $\lambda$ of the grid; its minimum,
#' `r fmt(as.numeric(bound), 4)`, is at $\lambda^* =$
#' `r fmt(attr(bound, "lambda"), 1)`, reached with
#' `r attr(bound, "iters")` iterations (`converged` is
#' `r attr(bound, "converged")`). $\lambda^*$ is the multiplier the 1% budget
#' implies on this grid, in index units per unit of $\theta$; per percentage point
#' of $\alpha$ it is `r fmt(attr(bound, "lambda") * gd / 100, 2)` index units.
#' 
#' The other discrete plans are the greedy sweep over the index weight $\omega$
#' (argument `w` of `sel_greedy()`, score $\omega u_i - \theta$), on a logarithmic
#' grid of 60 values from $10^{-6}$ to $10^{-1}$. The grid is logarithmic because
#' the increments of $\theta$ are of order $10^{-3}$ and the differences of $u_i$ of
#' order 1, so $\omega$ above about $10^{-2}$ returns the truncation plan and $\omega$ below
#' about $10^{-5}$ returns nearly the maximum-diversity plan: the frontier lives
#' between.
#' 
## -----------------------------------------------------------------------------
#| label: ocs-greedy-grid
ws <- 10^seq(-6, -1, length.out = 60)
front <- do.call(rbind, lapply(ws, function(w) {
  s <- sel_greedy(ctx, n_sel, w = w)
  data.frame(w = w, alpha = alpha_loss(s, ctx, gd), index = mean_index(s, ctx),
             Ne_par = ne_parents(s, ctx),
             theta = theta_group(s, ctx))
}))
a_trunc <- alpha_loss(tr, ctx, gd)               # alpha of the truncation plan
n_trunc <- sum(abs(front$alpha - a_trunc) < 1e-9)  # grid values that return truncation
key <- round(front[, c("alpha", "index")], 8)
n_distinct <- sum(!duplicated(key))
stopifnot(n_distinct >= 20,                      # the frontier is not degenerate
          n_trunc < nrow(front))                 # ... and it leaves truncation
inb <- front$alpha <= am
best_greedy <- max(front$index[inb])
best_relax  <- max(relax[a_relax <= am, "index"])
stopifnot(best_greedy < as.numeric(bound),
          book_cfg[["seed"]] != 1 || best_relax < best_greedy)   # an instance of seed 1, see text

#' 
#' At the 1% budget three numbers are in play. The best relaxation point of the
#' grid with $\alpha \le$ `r fmt(100 * am, 0)`% has index `r fmt(best_relax, 4)`; the
#' best greedy plan inside the budget, at $\alpha =$
#' `r fmt(front$alpha[inb][which.max(front$index[inb])], 5)`, has index
#' `r fmt(best_greedy, 4)`; the bound of @eq-ocs-bound, as computed, is
#' `r fmt(as.numeric(bound), 4)`. The chunk asserts feasible plan $<$ bound on any draw,
#' and relaxation point $<$ feasible plan for simulation seed 1 only: that order is an
#' instance, since which of the two is higher depends on the grid of $\lambda$ and on the
#' founder draw, and @eq-ocs-weak does not rely on it. On this draw a feasible plan above
#' a relaxation point inside the budget shows that the height of that point is not a
#' ceiling (@fig-ocs-relaxation); the bound lies above both. The gap between the greedy
#' plan and the bound, `r fmt(as.numeric(bound) - best_greedy, 3)` index units, is an
#' upper limit on what a better search could gain at this budget on this dataset, if
#' the computed bound is valid, which the paragraphs after @fig-ocs-relaxation examine; it is not an estimate
#' of that gain, which the decomposition of @eq-ocs-gap shows to be smaller.
#' 
## -----------------------------------------------------------------------------
#| label: fig-ocs-relaxation
#| fig-cap: "The continuous relaxation (grey circles, one per $\\lambda$ of @tbl-ocs-relaxation, joined by chords) and discrete plans (red: the greedy sweep of 60 index weights and three selections) on the plane of gene diversity loss $\\alpha$ against mean index. Heavy dotted vertical line: the 1% budget. Triangle: the Lagrangian bound of @eq-ocs-bound at that budget, from `ocs_bound()` ($\\lambda$ grid of 16 values, converged). Open red circle: the best greedy plan with $\\alpha \\le$ 1%, which lies above the highest relaxation point inside the budget and below the triangle. The height of a relaxation point is not a ceiling for plans that spend more of the budget; the triangle is. Teaching scale (25 + 25 lines, 2000 markers, $n$ = 60, $N$ = 625), simulation seed 1; random: one random subset, `set.seed(42)`."
#| fig-alt: "Mean index against gene diversity loss: a grey concave curve of relaxation points, red greedy plans, and a triangle above them at the 1% budget"
set.seed(42)
sels <- list(random = sel_random(ctx, n_sel), trunc_cap = sel_truncation_cap(ctx, n_sel),
             truncation = tr)
pts <- t(sapply(sels, function(s)
  c(alpha = alpha_loss(s, ctx, gd), index = mean_index(s, ctx))))
plot(a_relax * 100, relax[, "index"], type = "b", pch = 1, lty = 2, col = book_pal[["mid"]],
     xlab = "gene diversity loss, alpha (%)", ylab = "mean index (s.d.)",
     xlim = range(c(a_relax, pts[, "alpha"], front$alpha) * 100) + c(0, 0.4),  # room for the label
     ylim = range(c(relax[, "index"], pts[, "index"], front$index, as.numeric(bound))))
grid()
points(front$alpha * 100, front$index, pch = 20, cex = 0.7, col = book_pal[["loss"]])
points(pts[, "alpha"] * 100, pts[, "index"], pch = 19, col = book_pal[["loss"]])
text(pts[, "alpha"] * 100, pts[, "index"], rownames(pts), pos = c(2, 2, 1), cex = 0.7)
j <- which(inb)[which.max(front$index[inb])]
points(front$alpha[j] * 100, front$index[j], pch = 1, cex = 1.6, col = book_pal[["loss"]])
points(am * 100, as.numeric(bound), pch = 2, cex = 1.4, lwd = 2)
abline(v = am * 100, lty = 3, lwd = 2)
legend("bottomright",
       c("relaxation, one point per lambda", "greedy sweep and selections",
         "best greedy plan inside the budget", "Lagrangian bound at 1%"),
       col = c(book_pal[["mid"]], book_pal[["loss"]], book_pal[["loss"]], "black"), pch = c(1, 20, 1, 2),
       lty = c(2, NA, NA, NA), bty = "n", cex = 0.8)

#' 
#' The computed bound is not certified. `ocs_bound()` returns a value from a
#' projected-gradient run that a stalling rule stopped, and the run approaches
#' $V(\lambda)$ from below, so the computed value can sit below the true one by an
#' amount that `converged` does not measure. For one $\lambda$ that amount can be
#' bounded. With $\varphi(\mathbf{c}) = \mathbf{c}'\mathbf{u} - \lambda\,\mathbf{c}'\mathbf{f}\mathbf{c}$
#' concave and $\mathcal{C}$ the box and simplex of @eq-ocs-V, any iterate
#' $\mathbf{c}_k \in \mathcal{C}$ has
#' $V(\lambda) \le \varphi(\mathbf{c}_k) + \max_{\mathbf{c} \in \mathcal{C}}
#' \nabla\varphi(\mathbf{c}_k)'(\mathbf{c} - \mathbf{c}_k)$. The maximum of a linear function
#' over $\mathcal{C}$ is the mean of its $n$ largest coefficients, so this duality gap of the
#' Frank-Wolfe method costs one sort. The chunk repeats the projected-gradient loop of
#' `ocs_relaxation()` with `project_capped_simplex()` (printed in @sec-relaxation), checks that it
#' reproduces the computed bound term at $\lambda^*$, and adds the gap.
#' 
## -----------------------------------------------------------------------------
#| label: ocs-certificate
f_mat <- ctx[["f"]]; u <- ctx$index; cap <- 1 / n_sel
L_gersh <- max(rowSums(f_mat))                   # step of ocs_relaxation()
fw_term <- function(lam, theta_target, iters) {
  step <- 1 / (2 * lam * L_gersh); cv <- rep(1 / ctx$N, ctx$N)
  for (i in seq_len(iters))
    cv <- project_capped_simplex(cv + step * (u - 2 * lam * as.numeric(f_mat %*% cv)), cap)
  g   <- u - 2 * lam * as.numeric(f_mat %*% cv)
  val <- sum(cv * u) - lam * sum(cv * (f_mat %*% cv))          # phi(c_k), a lower value of V
  gap <- sum(sort(g, decreasing = TRUE)[seq_len(n_sel)]) / n_sel - sum(g * cv)
  c(computed = val + lam * theta_target, fw_gap = gap, certified = val + gap + lam * theta_target)
}
lam_star <- attr(bound, "lambda"); it_star <- attr(bound, "iters")
at_star  <- fw_term(lam_star, theta_max, it_star)
stopifnot(isTRUE(all.equal(unname(at_star[["computed"]]), as.numeric(bound))),
          at_star[["certified"]] >= at_star[["computed"]],
          at_star[["certified"]] > best_greedy)

#' 
#' At $\lambda^* =$ `r fmt(lam_star, 1)` and `r it_star` iterations the duality gap is
#' `r fmt(at_star[["fw_gap"]], 4)` index units: the certified value of the bound term is
#' `r fmt(at_star[["certified"]], 4)`, against the computed `r fmt(as.numeric(bound), 4)`.
#' Every plan inside the budget therefore has a mean index of at most
#' `r fmt(at_star[["certified"]], 4)`, and the gap to the best greedy plan is at most
#' `r fmt(at_star[["certified"]] - best_greedy, 3)`, where
#' `r fmt(as.numeric(bound) - best_greedy, 3)` was computed. The certificate is for this
#' $\lambda^*$, this budget and this iteration count on this draw; the other multipliers
#' of the grid, other draws and $N = 10{,}000$ (@sec-scaling) are not certified here.
#' The stalling rule is therefore a screen: it fired on a relative change below
#' $10^{-3}$ of the minimum, and the shortfall of the value it reported is bounded by
#' the duality gap just given, which that relative change does not bound.
#' 
#' The gap of `r fmt(as.numeric(bound) - best_greedy, 3)` is not all search headroom, and
#' three parts of it can be separated. The telescoping identity, with $F(\theta)$ the
#' continuous frontier at group coancestry $\theta$ (the minimum of @eq-ocs-bound over all
#' $\lambda$), $\theta_g$ the $\theta$ of the best greedy plan inside the budget and
#' $\bar u_g$ its index, is
#' 
#' $$\begin{aligned}
#'   \underbrace{\text{bound} - \bar u_g}_{\text{gap}} &=
#'   \underbrace{\text{bound} - F(\theta_{\max})}_{\text{grid of }\lambda}
#'   + \underbrace{F(\theta_{\max}) - F(\theta_g)}_{\text{budget left unspent}} \\
#'   &\quad + \underbrace{F(\theta_g) - \bar u_g}_{\text{remainder}},
#' \end{aligned}$$ {#eq-ocs-gap}
#' 
#' with `bound` the computed value of the chapter. The chunk replaces each $F$ by the
#' smallest certified bound term over a golden-section search of $\log_{10}\lambda$
#' between 1.5 and 2.4, each term with its own duality gap, so each is an upper
#' estimate of $F$ (by at most the duality gap of its iterate) and the three parts add to
#' the gap exactly.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-gap
#| tbl-cap: "Decomposition of the gap between the computed bound and the best greedy plan inside the 1% budget (@eq-ocs-gap), simulation seed 1, $n$ = 60. Parts: the grid of $\\lambda$ (computed bound against the refined certified minimum of @eq-ocs-bound at the budget); the budget left unspent (the refined minimum at the budget against the one at the greedy plan's own $\\theta_g$); the remainder (the refined minimum at $\\theta_g$ against the greedy plan's index: greedy shortfall and integrality gap together, not separated here). index: index s.d.; share: percent of the gap. Each refined value carries its duality gap, at most about 0.001, as an upper estimate. Four decimals."
theta_g <- front$theta[inb][which.max(front$index[inb])]
stopifnot(isTRUE(all.equal(theta_g, 1 - gd * (1 - front$alpha[inb][which.max(front$index[inb])]))))
dual_min <- function(theta_target) {
  o <- optimize(function(l) fw_term(10^l, theta_target, it_star)[["certified"]],
                interval = c(1.5, 2.4), tol = 0.01)
  c(lambda = 10^o[["minimum"]], F = o[["objective"]])
}
F_b <- dual_min(theta_max); F_g <- dual_min(theta_g)
stopifnot(F_b[["lambda"]] > 10^1.6, F_b[["lambda"]] < 10^2.3,    # minima inside the interval
          F_g[["lambda"]] > 10^1.6, F_g[["lambda"]] < 10^2.3)
parts <- c(as.numeric(bound) - F_b[["F"]], F_b[["F"]] - F_g[["F"]], F_g[["F"]] - best_greedy)
stopifnot(isTRUE(all.equal(sum(parts), as.numeric(bound) - best_greedy)),
          all(parts > 0))
knitr::kable(fmt(data.frame(part = c("grid of lambda", "budget left unspent", "remainder"),
                            index = parts, share = 100 * parts / sum(parts)), 4),
             col.names = c("part", "index", "share (%)"))

#' 
#' Of the gap, `r fmt(100 * parts[1] / sum(parts), 0)`% comes from the 16-point grid of
#' $\lambda$, `r fmt(100 * parts[2] / sum(parts), 0)`% from the budget the greedy plan
#' leaves unspent ($\alpha =$ `r fmt(front$alpha[inb][which.max(front$index[inb])], 5)`
#' of the 0.01 allowed), and `r fmt(100 * parts[3] / sum(parts), 0)`% is the remainder,
#' which holds the greedy plan's shortfall against the best discrete plan of its own
#' $\alpha$ together with the integrality gap of the relaxation; this chapter does not
#' separate the two, and no search closes the second. The unspent-budget share is
#' partly an artefact of the 60-value sweep of $\omega$: the best plan inside the budget
#' is at $\alpha =$ `r fmt(front$alpha[inb][which.max(front$index[inb])], 5)` and the sweep
#' plan with the smallest $\alpha$ above the budget is at
#' `r fmt(min(front$alpha[!inb]), 5)`, with no sweep plan between them, so a finer sweep
#' of $\omega$, or any search that moves a plan toward the budget, could recover part of
#' that share; this chapter does not measure how much, and the split is a statement about
#' this greedy plan on this draw. On this draw, then, what a better search can recover
#' is part of the unspent budget and part of the remainder, and how much of them it does
#' recover is the subject of @sec-advanced. The refined search puts
#' the multiplier at the budget at $\lambda =$ `r fmt(F_b[["lambda"]], 1)`, against
#' $\lambda^* =$ `r fmt(lam_star, 1)` on the coarse grid.
#' 
#' The same multiplier prices the penalty of `make_fitness()`. In units of $\alpha$ the
#' shadow price of the budget is $\lambda\,GD_{\text{ref}}$, since
#' $\Delta\theta = GD_{\text{ref}}\,\Delta\alpha$: `r fmt(lam_star * gd, 1)` index units per
#' unit of $\alpha$ at $\lambda^*$ and `r fmt(F_b[["lambda"]] * gd, 1)` at the refined
#' $\lambda$, against `penalty = 1000`, a ratio of `r fmt(1000 / (lam_star * gd), 0)`
#' and `r fmt(1000 / (F_b[["lambda"]] * gd), 0)`. The continuous frontier is concave, so
#' along it an overshoot $\Delta\alpha$ of the budget gains at most that price
#' $\times\,\Delta\alpha$ (to the resolution of the $\lambda$ search) and costs
#' `penalty` $\times\,\Delta\alpha$ in `make_fitness()`: a penalty well above the price
#' makes an overshoot unprofitable along the frontier. That does not make a search
#' return a feasible plan, which is why `alpha_loss()` of the returned plan is checked.
#' The budget itself carries the Monte Carlo error of $GD_{\text{ref}}$: its standard error at
#' $B$ = 400 is `r fmt_sci(null$gd_sd / sqrt(400))`, which at first order moves the bound
#' by $\lambda^* (1 - \alpha_{\max})$ times that, `r fmt(lam_star * (1 - am) * null$gd_sd / sqrt(400), 4)`
#' index units (`r fmt(100 * lam_star * (1 - am) * null$gd_sd / sqrt(400) / (as.numeric(bound) - best_greedy), 0)`%
#' of the gap), the plans held fixed; the $\alpha$ of every plan also moves with $GD_{\text{ref}}$, which this
#' first-order figure does not follow.
#' 
#' ::: {.callout-warning}
#' ## An under-converged relaxation reports a value that is too small
#' 
#' Projected gradient approaches $V(\lambda)$ from below, so an under-converged
#' relaxation understates $V(\lambda)$ and, with it, the bound of @eq-ocs-bound,
#' which then stops being one. The diagnostic is the penalised value
#' $V = \bar u_\lambda - \lambda\,\theta_\lambda$ (@tbl-ocs-convergence), not the index: by @eq-ocs-weak
#' $V(\lambda) \ge \bar u_S - \lambda\theta_S$ for every discrete plan, so a
#' relaxation whose $V$ is *below* a discrete plan's is not converged. The index of a converged
#' relaxation can lie below that of a discrete plan with no contradiction, because
#' the relaxation is the more diverse and pays $\lambda$ per unit of $\theta$.
#' :::
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-convergence
#| tbl-cap: "Convergence of the relaxation at $\\lambda$ = 10 against the number of projected-gradient iterations. Columns: $\\bar u_\\lambda$; $\\theta_\\lambda$; $V = \\bar u_\\lambda - \\lambda\\theta_\\lambda$, the penalised value. Last row: the truncation plan, which is discrete (V computed with its own index and $\\theta$). Teaching scale, simulation seed 1; four decimals."
lam <- 10
its <- c(50, 500, 4000, 16000)
conv <- do.call(rbind, lapply(its, function(it) {
  r <- ocs_relaxation(ctx, n_sel, lam, iters = it)
  data.frame(iterations = it, index = r[, "index"], theta = r[, "theta"],
             V = r[, "index"] - lam * r[, "theta"], row.names = NULL)
}))
disc <- data.frame(iterations = NA, index = mean_index(tr, ctx),
                   theta = theta_group(tr, ctx),
                   V = mean_index(tr, ctx) - lam * theta_group(tr, ctx))
rel_change <- abs(conv$V[4] - conv$V[3]) / abs(conv$V[3])
stopifnot(conv$V[1] < disc$V,                # 50 iterations: V below a feasible plan
          conv$V[3] >= disc$V,               # 4000 iterations: V above it
          all(diff(conv$V) >= 0),            # V rises with iterations
          rel_change < 1e-3)                 # the tol of ocs_bound(), applied here to V
# weak duality (eq. ocs-weak) for every discrete plan of the chapter, lambda = 10
plans <- c(sels, lapply(seq_len(nrow(front)), function(i) sel_greedy(ctx, n_sel, w = front$w[i])))
Vplan <- vapply(plans, function(s) mean_index(s, ctx) - lam * theta_group(s, ctx), numeric(1))
stopifnot(all(Vplan <= conv$V[4] + 1e-8))
knitr::kable(fmt(rbind(conv, disc), 4),
             col.names = c("iterations", "$\\bar u_\\lambda$", "$\\theta_\\lambda$",
                           "$V = \\bar u_\\lambda - \\lambda\\theta_\\lambda$"))

#' 
#' At 50 iterations $V$ is `r fmt(conv$V[1], 4)`, below the discrete plan's
#' `r fmt(disc$V, 4)`; at 4000 it is `r fmt(conv$V[3], 4)`, above; from 4000 to
#' 16000 it moves by `r fmt_sci(100 * rel_change)`% (@tbl-ocs-convergence). The chunk
#' asserts that ordering, that $V$ does not fall as iterations grow, that the relative change
#' in $V$ from 4000 to 16000 iterations is below $10^{-3}$, and that no discrete plan of the chapter (all
#' `r length(plans)` of them) has a penalised value above the converged $V$. The
#' tolerance is the same relative $10^{-3}$ as the `tol` of `ocs_bound()`, but
#' `ocs_bound()` applies it to the bound value $V(\lambda) + \lambda\theta_{\max}$,
#' not to $V$ at $\lambda = 10$, and to the minimum of that value over the grid of
#' $\lambda$ it is given (between an iteration count and its double), not to each
#' $\lambda$ separately. "Converged" here means that relative change at
#' $\lambda = 10$ at this scale: a stalling criterion, the value stopped moving as
#' the count grew, not a certificate that it equals $V(\lambda)$. This chapter does not
#' measure larger $\lambda$ or larger $N$; `ocs_bound()` doubles the count until
#' the minimum of the bound value over the grid it is given stops moving by more than
#' `tol`, rather than assuming that a count that stalls here stalls there.
#' 
#' ## Setting the budget {#sec-ocs-budget}
#' 
#' The budget should not be chosen a priori. Pure truncation, the unconstrained
#' optimum of the index, has loss $\alpha_{\text{trunc}}$: the $\alpha$ at which the
#' constraint stops binding. It is not the largest $\alpha$ any $n$-subset reaches
#' (a minimum-diversity selection would exceed it); it is the largest a
#' gain-maximising selection ever needs (@sec-baseline). A budget
#' $\alpha_{\max} \ge \alpha_{\text{trunc}}$ restricts nothing, and
#' `stage2_select()` warns that the constraint is inoperative for any requested
#' $\alpha$ above this ceiling, and then still runs the DE for that scenario and
#' returns its plan under the `DE_alpha_*` label like any other. Here
#' $\alpha_{\text{trunc}} =$ `r fmt(a_trunc, 4)` for $B$ = 400 random subsets and the
#' default null seed 7. That is a Monte Carlo estimate, and the chunk below redraws the
#' null with five other seeds at four values of $B$.
#' 
## -----------------------------------------------------------------------------
#| label: ocs-null-b
# alpha_trunc of the truncation plan against B and the seed of the null
bs <- c(50, 100, 400, 1600)
a_B <- sapply(bs, function(B) vapply(1:5, function(sd)
  alpha_loss(tr, ctx, null_distribution(ctx, n_sel, B = B, B_full = 1, seed = sd)[["gd_ref"]]),
  numeric(1)))
colnames(a_B) <- bs
rng <- function(B) fmt(range(a_B[, as.character(B)]), 4)

#' 
#' At $B$ = 400 the five seeds give $\alpha_{\text{trunc}}$ between `r rng(400)[1]` and
#' `r rng(400)[2]` (s.d. `r fmt_sci(sd(a_B[, "400"]))`), at $B$ = 1600 between
#' `r rng(1600)[1]` and `r rng(1600)[2]`, and at $B$ = 100 between `r rng(100)[1]` and
#' `r rng(100)[2]`; at $B$ = 50 the range is `r rng(50)[1]` to `r rng(50)[2]` (s.d.
#' `r fmt_sci(sd(a_B[, "50"]))`). Rounded to three decimals the values at
#' $B \ge$ 100 are all `r paste(unique(as.vector(round(a_B[, bs >= 100], 3))), collapse = ", ")`. On
#' this dataset, then, the fourth decimal of $\alpha_{\text{trunc}}$ at $B$ = 400 is
#' Monte Carlo noise, and the third is stable from $B$ = 100 and not at $B$ = 50. The
#' standard error of $GD_{\text{ref}}$ itself, `r fmt_sci(null$gd_sd / sqrt(400))` at
#' $B$ = 400, enters the budget through @eq-ocs-theta-max; its effect on the bound is
#' given after @tbl-ocs-gap.
#' 
#' @fig-ocs-frontier traces what each budget costs: the greedy frontier over the
#' index weight $\omega$ of the grid of @sec-relaxation. The frontier is the set of
#' feasible plans the greedy finds; it is a lower bound on the constrained optimum,
#' not the optimum. @tbl-ocs-frontier lists a subset of its plans.
#' 
## -----------------------------------------------------------------------------
#| label: fig-ocs-frontier
#| fig-alt: "Mean index against gene diversity loss for the distinct greedy plans, rising and flattening towards the truncation plan"
#| fig-cap: "The greedy frontier over the index weight $\\omega$ (60 values, logarithmic from $10^{-6}$ to $10^{-1}$): mean index against gene diversity loss $\\alpha$, one point per distinct plan; plans that coincide are drawn once. Dashed red line: $\\alpha_{\\text{trunc}}$, the loss of the truncation plan; heavy dotted black line: the 1% budget of @fig-ocs-relaxation. Teaching scale, simulation seed 1, $n$ = 60, $N$ = 625; $\\alpha$ against `gd_ref` from $B$ = 400 random subsets (seed 7)."
fd <- front[!duplicated(key), ]
fd <- fd[order(fd$alpha), ]
plot(fd$alpha * 100, fd$index, type = "n",
     xlab = "gene diversity loss, alpha (%)", ylab = "mean index (s.d.)")
grid()
lines(fd$alpha * 100, fd$index, type = "b", pch = 19, col = book_pal[["ink"]])
abline(v = a_trunc * 100, lty = 2, lwd = 1.5, col = book_pal[["loss"]])
abline(v = am * 100, lty = 3, lwd = 2)
text(a_trunc * 100, min(fd$index), "truncation", pos = 2, cex = 0.7, col = book_pal[["loss"]])
text(am * 100, min(fd$index), "1% budget", pos = 4, cex = 0.7)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-frontier
#| tbl-cap: "Every sixth distinct plan of the greedy frontier of @fig-ocs-frontier, in order of $\\alpha$. Columns: index weight $\\omega$; $\\alpha$ (proportion); mean index $\\bar u_S$ (s.d.); effective number of parents $N_{e,\\text{par}}$. Four decimals; teaching scale, simulation seed 1."
sub <- fd[seq(1, nrow(fd), by = 6), c("w", "alpha", "index", "Ne_par")]
sub$w <- format(sub$w, digits = 2, scientific = TRUE)    # w spans five decades
knitr::kable(fmt(sub, 4), row.names = FALSE, col.names = c("$\\omega$", "$\\alpha$", "$\\bar u_S$", "$N_{e,\\text{par}}$"))
# secant slopes of the frontier between fixed levels of alpha (percent)
lev <- c(-1, 0, 1, 2, 3, 100 * a_trunc)
ip <- approx(fd$alpha * 100, fd$index, xout = lev)$y
secant <- diff(ip) / diff(lev)               # index per percentage point of alpha

#' 
#' Of the 60 values of $\omega$, `r n_distinct` give distinct plans and
#' `r n_trunc` return the truncation plan (@tbl-ocs-frontier). Linear interpolation of the distinct plans gives, between
#' $\alpha$ = -1, 0, 1, 2, 3% and $\alpha_{\text{trunc}}$, a secant slope of
#' `r paste(fmt(secant, 2), collapse = ", ")` index units per percentage point of
#' $\alpha$. This shows that on this dataset the cost of diversity is largest at low $\alpha$ and
#' falls towards $\alpha_{\text{trunc}}$; the greedy frontier is a heuristic, not
#' the optimum, and the slopes are secants of a noisy curve. It does not locate a sharp knee, and none is
#' claimed. Where along it to set the budget is the committee's decision. A grid of $\omega$
#' in the wrong units (the integers $1, 2, 3, \dots$, say) returns the truncation
#' plan for every value and the frontier collapses to one point; the grid has to be in the units of $\omega$
#' that move the plan, which is why the chunk asserts that the sweep has at least
#' 20 distinct plans.
#' 
#' ### How $\alpha_{\text{trunc}}$ moves when $\mathbf{f}$ moves
#' 
#' $\alpha_{\text{trunc}}$ is quoted to four decimals, which invites more
#' confidence than the marker panel supports. The same panel feeds $\mathbf{f}$ and
#' therefore $GD_{\text{ref}}$ and $\alpha_{\text{trunc}}$. In the experiment below
#' $\mathbf{f}$, the null and $\alpha_{\text{trunc}}$ are rebuilt under a minor-allele-frequency
#' (MAF) filter, a density and an ascertainment scenario (@tbl-ocs-panel-seed1), **but the index is not**:
#' `ctx$traits` stays the one made from all markers, so A5 (the panel is the causal
#' set) is dropped here and the result concerns a fixed index with a thinned
#' $\mathbf{f}$, not a change of genotyping platform. Each panel's null is
#' `null_distribution()` with its default seed 7, so the random subsets are the
#' same draws of hybrids in every panel.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-panel-seed1
#| tbl-cap: "$GD_{\\text{ref}}$ and $\\alpha_{\\text{trunc}}$ under five marker panels, one founder draw (simulation seed 1, teaching scale, $n$ = 60). markers: panel size; $GD_{\\text{ref}}$: mean $GD$ of $B$ = 250 random subsets; $\\alpha_{\\text{trunc}}$: loss of the truncation plan. MAF filters on the frozen pool frequencies `ctx$p0`; the last row keeps the markers polymorphic in pool A. Four decimals."
ceiling_for <- function(keep, label, B = 250) {
  Xs <- ctx$X[, keep, drop = FALSE]
  ck <- build_ctx(X = Xs, f = molecular_coancestry(Xs), G = NULL,
                  traits = ctx$traits, ped = ctx$ped, n_lines = ctx$n_lines,
                  pool = ctx$pool, fL = NULL, cfg = ctx$cfg)
  nl <- null_distribution(ck, n_sel, B = B, B_full = 1)
  data.frame(panel = label, markers = ncol(Xs), gd_ref = nl$gd_ref,
             alpha_trunc = alpha_loss(sel_truncation(ck, n_sel), ck, nl$gd_ref))
}
maf <- pmin(ctx$p0, 1 - ctx$p0)
polyA <- colMeans(simulate_lines(book_cfg)[seq_len(book_cfg$n_pool_A), ] / 2)
sens <- rbind(
  do.call(rbind, lapply(c(0, 0.01, 0.05, 0.10),
    function(t) ceiling_for(maf >= t, sprintf("MAF >= %.2f", t)))),
  ceiling_for(polyA > 0 & polyA < 1, "ascertained in pool A"))
knitr::kable(fmt(sens, 4),
             col.names = c("panel", "markers", "$GD_{\\text{ref}}$", "$\\alpha_{\\text{trunc}}$"))

#' 
#' On this founder draw $GD_{\text{ref}}$ moves by
#' `r fmt(100 * (max(sens$gd_ref) / min(sens$gd_ref) - 1), 0)`% across these
#' panels and $\alpha_{\text{trunc}}$ by
#' `r fmt(100 * (max(sens$alpha_trunc) / min(sens$alpha_trunc) - 1), 1)`%
#' (@tbl-ocs-panel-seed1). One founder draw does not say how typical that is. The
#' five panels, and 18 thinned ones (three sizes, six random subsets each;
#' @tbl-ocs-thin), 23 panels per draw in all, were rebuilt on 20 founder draws
#' (simulation seeds 1 to 20; @tbl-ocs-panel-spread for the five;
#' `Rscript book/scripts/regenerate.R ocs_panel`, which writes
#' `book/data/ocs_panel_sweep.csv` and is reproducible from this repository).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-panel-spread
#| tbl-cap: "Movement of $GD_{\\text{ref}}$ and of $\\alpha_{\\text{trunc}}$ across the five marker panels of @tbl-ocs-panel-seed1, over 20 founder draws (simulation seeds 1 to 20; teaching scale, $n$ = 60). For each draw the movement is $100(\\max/\\min - 1)$ over the five panels, in percent. Rows: mean, s.d., minimum, maximum and median over the 20 draws, and the value of seed 1. Two decimals."
sw <- read.csv(book_data("ocs_panel_sweep.csv"))
five <- sw[!grepl("thinned", sw[["panel"]]), ]
mv <- function(v) tapply(v, five[["seed"]], function(x) 100 * (max(x) / min(x) - 1))
m_gd <- mv(five[["gd_ref"]]); m_al <- mv(five[["alpha_trunc"]])
stopifnot(length(m_al) == 20, isTRUE(all.equal(unname(m_al[1]),
  100 * (max(sens$alpha_trunc) / min(sens$alpha_trunc) - 1), tolerance = 1e-6)))
ratio <- m_gd / m_al                            # per draw, movement of GD_ref over that of alpha_trunc
stopifnot(all(ratio > 1))                       # alpha_trunc moves less than GD_ref in every draw
sm <- function(x) c(mean = mean(x), sd = sd(x), min = min(x), max = max(x),
                    median = median(x), `seed 1` = x[[1]])
knitr::kable(fmt(data.frame(statistic = names(sm(m_gd)), gd_ref = sm(m_gd),
                            alpha_trunc = sm(m_al), row.names = NULL), 2),
             col.names = c("statistic", "$GD_{\\text{ref}}$ movement (%)",
                           "$\\alpha_{\\text{trunc}}$ movement (%)"))

#' 
#' Across the 20 draws $GD_{\text{ref}}$ moves by a mean of
#' `r fmt(mean(m_gd), 1)`% (range `r fmt(min(m_gd), 1)` to `r fmt(max(m_gd), 1)`%) and
#' $\alpha_{\text{trunc}}$ by a mean of `r fmt(mean(m_al), 1)`% (s.d.
#' `r fmt(sd(m_al), 1)`, range `r fmt(min(m_al), 1)` to `r fmt(max(m_al), 1)`%); the
#' ratio of the two means is `r fmt(mean(m_gd) / mean(m_al), 1)`. Seed 1, the
#' draw of @tbl-ocs-panel-seed1, is `r fmt(m_al[[1]], 1)`%, below the median of
#' `r fmt(median(m_al), 1)`%. The chunk asserts that the seed-1 value of this file equals
#' the live value of @tbl-ocs-panel-seed1. The ratio of means hides the spread between
#' draws: the per-draw ratio of the two movements has median `r fmt(median(ratio), 1)`,
#' minimum `r fmt(min(ratio), 1)` and maximum `r fmt(max(ratio), 1)`, and
#' $\alpha_{\text{trunc}}$ moves by more than 10% in
#' `r sum(m_al > 10)` of the 20 draws; in the draw where it moves most (seed
#' `r names(which.max(m_al))`) it moves `r fmt(max(m_al), 1)`% against
#' `r fmt(m_gd[[names(which.max(m_al))]], 1)`% for $GD_{\text{ref}}$. This measures that
#' the ceiling $\alpha_{\text{trunc}}$ of one fixed truncation plan moves, in relative
#' terms, less than the diversity level it is computed from in each of the 20 draws (the
#' chunk asserts it), not that it does not move. A ratio of two diversities measured on the same panel cancels the
#' part of the shift that numerator and denominator share; the table shows that
#' cancellation is partial. What a budget $\alpha_{\max}$ costs in index across panels
#' was not measured (the index and the plan are held fixed here, with A5 dropped), so
#' nothing above shows that a budget is portable in what it buys. The spread is a
#' property of this simulator at this scale (25 + 25 lines, 2000 markers), not
#' measured at another.
#' 
#' Density adds noise (@tbl-ocs-thin). Each draw's panel was thinned to 250, 500 and 1000 markers,
#' six independent subsets each, the subsets drawn before any `null_distribution()` call
#' (the callout on `null_distribution()` below).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-thin
#| tbl-cap: "$\\alpha_{\\text{trunc}}$ under random thinning of the marker panel, over 20 founder draws (simulation seeds 1 to 20; teaching scale, $n$ = 60). The full-panel value is from $B$ = 250 random subsets, the thinned values from $B$ = 200. markers: panel size (full panel 2000); bias: mean over draws of (mean of 6 thinned subsets minus the full-panel $\\alpha_{\\text{trunc}}$); s.e. of bias: its standard error over draws; rel. s.d.: s.d. of the 6 subsets divided by their mean, in percent, median, minimum and maximum over draws; draws within 1 s.d.: draws, of 20, in which the mean of the 6 subsets lies within one s.d. of the full-panel value (a check that cannot fail often: most draws are expected to pass with no bias at all, the expected count is in the text). Four decimals for the bias and its s.e., one for the relative s.d."
full <- sw[sw[["panel"]] == "MAF >= 0.00", c("seed", "alpha_trunc")]
names(full)[2] <- "a_full"
th <- merge(sw[grepl("thinned", sw[["panel"]]), ], full, by = "seed")
agg <- function(d) {
  m <- mean(d$alpha_trunc); s <- sd(d$alpha_trunc)
  data.frame(m = m, s = s, diff = m - d$a_full[1])
}
by_draw <- do.call(rbind, lapply(split(th, list(th$markers, th$seed)), function(d)
  cbind(markers = d$markers[1], seed = d$seed[1], agg(d))))
stopifnot(nrow(by_draw) == 60)
nsub <- unique(vapply(split(th, list(th$markers, th$seed)), nrow, integer(1)))
stopifnot(identical(nsub, 6L))                  # six thinned subsets per cell
# under zero bias, with the 6 subsets as independent draws around the full-panel
# value, |mean - full| / (s / sqrt(6)) is t with 5 df, so |mean - full| <= s has
# probability P(|t_5| <= sqrt(6))
p_in <- 2 * pt(sqrt(nsub), df = nsub - 1) - 1
thin_tab <- do.call(rbind, lapply(split(by_draw, by_draw$markers), function(d)
  data.frame(markers = d$markers[1], bias = mean(d$diff),
             se = sd(d$diff) / sqrt(nrow(d)),
             rel_sd_median = median(100 * d$s / d$m),
             rel_sd_min = min(100 * d$s / d$m), rel_sd_max = max(100 * d$s / d$m),
             within_1sd = sum(abs(d$diff) <= d$s))))
thin_tab[c("bias", "se")] <- lapply(thin_tab[c("bias", "se")], formatC, format = "f", digits = 4)
knitr::kable(fmt(thin_tab, 1), row.names = FALSE,
             col.names = c("markers", "bias", "s.e. of bias", "rel. s.d. median (%)",
                           "rel. s.d. min (%)", "rel. s.d. max (%)", "draws within 1 s.d."))

#' 
#' At 250 markers the mean over six subsets differs from the full-panel value by
#' `r thin_tab$bias[thin_tab$markers == 250]` on average
#' (s.e. `r thin_tab$se[thin_tab$markers == 250]` over draws), inside one
#' s.d. of the six subsets in `r thin_tab$within_1sd[thin_tab$markers == 250]` of 20
#' draws (`r thin_tab$within_1sd[thin_tab$markers == 500]` and
#' `r thin_tab$within_1sd[thin_tab$markers == 1000]` at 500 and 1000 markers). That
#' count does not test for bias: with no bias, and the six subsets taken as independent
#' draws around the full-panel value, the mean of six lies within one s.d. of the six
#' with probability `r fmt(p_in, 3)`, so `r fmt(20 * p_in, 1)` of 20 draws are expected
#' to pass, and the observed counts are what zero bias predicts. The s.d. itself is a median of
#' `r fmt(thin_tab$rel_sd_median[thin_tab$markers == 250], 0)`% of the estimate
#' (range `r fmt(thin_tab$rel_sd_min[thin_tab$markers == 250], 0)` to
#' `r fmt(thin_tab$rel_sd_max[thin_tab$markers == 250], 0)`%) (@tbl-ocs-thin). That is a
#' measurement on six subsets per cell, with no interval on the s.d. itself. What
#' it supports, through the s.e. over draws and not through the count above, is that no
#' bias of a thin panel's $\alpha_{\text{trunc}}$ was detected over founder draws, at a
#' resolution of about
#' `r fmt(2 * as.numeric(thin_tab$se[thin_tab$markers == 250]), 3)` (two standard
#' errors at 250 markers, against a mean full-panel $\alpha_{\text{trunc}}$ of
#' `r fmt(mean(full$a_full), 3)`), so a bias of a few percent of $\alpha_{\text{trunc}}$ is
#' not excluded; and that a single thinned subset of 250 markers of this panel gives an
#' estimate with a median relative spread of `r fmt(thin_tab$rel_sd_median[thin_tab$markers == 250], 0)`%. The thinned panels are random
#' subsets of the same 2000 markers, so both statements concern subsampling one panel,
#' not independent panels or genotyping platforms (the callout below on the panel and
#' the budget). A single thin-panel study cannot tell which side of the full-panel value
#' it landed on.
#' 
#' :::: {.callout-warning}
#' ## `null_distribution()` reseeds, and will freeze a resampling loop
#' 
#' It calls `set.seed(seed)` on entry, with `seed = 7` by default, so the random
#' stream is reset every time it is invoked. Any `sample()` written *after* it
#' inside a loop draws the same values on every pass, and a replication study
#' becomes one replicate reported with a spurious standard deviation. The chunk
#' checks the mechanism.
#' 
## -----------------------------------------------------------------------------
#| label: ocs-reseed
draw_after_null <- function() {
  null_distribution(ctx, n_sel, B = 5, B_full = 1)
  sample.int(ctx$m, 5)
}
stopifnot(identical(draw_after_null(), draw_after_null()))

#' 
#' Draw randomisation up front, as the cached sweep does, or pass a varying `seed`.
#' ::::
#' 
#' :::: {.callout-warning}
#' ## Quote $\alpha_{\text{trunc}}$ and the budget with the panel that produced them
#' 
#' $\alpha_{\text{trunc}}$ is a property of the germplasm *and* the marker panel.
#' Re-derive it whenever the panel changes and do not compare an $\alpha$ across
#' studies genotyped differently. The spread measured in @tbl-ocs-panel-spread is across founder draws
#' at one platform and one scale; it is not a measure of the difference between two
#' real platforms.
#' ::::
#' 
#' ## A caveat carried over from the OCS literature
#' 
#' @gomezromano2016 (p. 7, their Fig. 1 and p. 8, their Fig. 2) study contributions
#' optimised, in their strategy CHR_ove, to minimise the average genomic coancestry of
#' chromosome 1 (the objective) under a restriction on the rate of genomic coancestry of
#' the rest of the genome (their Table 1: restriction "overall rate of genomic
#' coancestry"; the Fig. 1 caption: "the whole genome except chromosome 1", restricted to
#' 0.1% per generation), with populations of $N = 20, 100, 200$ candidates. The regional
#' quantity is therefore the objective, and the restricted quantity, the one whose
#' realised rate they compare with the expected one, is that of the rest of the genome,
#' which is the kind of object this book bounds. They compute the expected rate of
#' coancestry in the next generation as follows (@eq-ocs-gr-delta):
#' 
#' $$E(\Delta f_{t+1}) \;=\; \frac{\mathbf{c}_t'\,\mathbf{f}_{x,t}\,\mathbf{c}_t - \bar f_t}{1 - \bar f_t},$$ {#eq-ocs-gr-delta}
#' 
#' with $\mathbf{c}_t$ the contributions, $\mathbf{f}_{x,t}$ the coancestry matrix of
#' the candidates computed from marker genotypes for the part of the genome in question
#' (the paper's $\mathbf{G}_{x,t}$, written $\mathbf{f}$ here, as for @eq-ocs-gr),
#' $\bar f_t$ the average coancestry in the candidates' generation (the paper's $f_t$,
#' written with a bar for a mean) and $\Delta f_{t+1}$ the paper's rate of increase
#' of coancestry per generation (not a symbol of @sec-notation, which has $\Delta F$ for
#' the rate of inbreeding under drift). Two measurements are reported.
#' 
#' - Fig. 1: with the restriction on the rest of the genome set at 0.1%, the realised
#'   rate of that part was approximately 1.4%, 0.3% and 0.2% for $N = 20, 100, 200$, always above the restriction while
#'   the expected rate met it; the gap between expected and realised rate tended
#'   to grow as $N$ fell.
#' - Fig. 2: for three sets of parents with the contributions held fixed, 1000
#'   offspring generations were drawn; the realised average coancestry was always
#'   above the expected value, and the observed rate was approximately double the
#'   intended rate (at $N = 20$).
#' 
#' In the paper's design the contributions are optimised on marker loci, and the true
#' coancestry, its main comparison criterion, is measured on non-marker loci in linkage
#' disequilibrium with them (Methods, p. 3: "marker loci were used for taking management
#' decisions, whereas non-marker loci were used to measure true coancestry"; the
#' criterion is on p. 4). The expected rate is computed from marker genotypes (p. 7: "ft
#' and Gx were computed from marker genotypes"). Which of the two sets of
#' loci the realised rate plotted in Figs. 1 and 2 uses is not stated in the text read
#' here; the text of p. 7 says only that the excess "was also observed when the rate of
#' coancestry was computed based on observed SNP genotypes" (for their Tables 3 and 4).
#' Whatever the plotted loci, the paper's discrepancy between expected and true rate can
#' mix two causes that the design does not separate: the estimation of the coancestry of
#' non-marker loci from markers (the paper assumes the marker matrix to be "an estimate of
#' the true coancestry matrix", p. 3) and the Mendelian-inheritance variance terms discussed next. This
#' book's $\theta_S$ is defined on the panel itself (assumption 4 of @sec-ocs-assumptions), where the first
#' cause does not arise.
#' 
#' The paper's Discussion (p. 11) states that the predicted value "was consistently
#' biased downward" and that the bias grew as $N$ fell, and suggests that terms from
#' Mendelian inheritance variance are missing from an equation derived for the
#' infinitesimal model with pedigree coancestry; that is the authors' suggestion,
#' not a derivation. No single factor of two follows from these: it is about 2 in
#' one resampling analysis at $N = 20$ and about 14, 3 and 2 against the restriction
#' at $N = 20, 100, 200$ (the ratios $1.4/0.1$, $0.3/0.1$ and $0.2/0.1$ of the rates
#' quoted above, not a bias factor). They add that this bias would have a more
#' profound effect when $\mathbf{c}'\mathbf{f}\mathbf{c}$ is used as a restriction
#' on the maximum coancestry allowed than when it is minimised in an objective
#' function (p. 11); the budget $\alpha_{\max}$ of this book is a restriction of the
#' second kind. What the paper does not show is whether the same bias holds for hybrids
#' of two heterotic pools, at other $N$, or for a restriction on the level
#' $\theta_S$ of a selected set rather than on the predicted rate $\Delta f_{t+1}$ of
#' the next generation.
#' 
#' This does **not** affect the $\theta_S$ computed in this book: $\mathbf{f}$ is
#' measured on the marker genotypes of an already-realised hybrid population, with no
#' forward-prediction step. It becomes relevant when the pipeline plans a further
#' generation from the selected hybrids, predicting *their* offspring's coancestry
#' from a contribution vector, as in @eq-ocs-gr-delta: the quantity the paper found
#' biased downward, in its setting, is that predicted rate, and a budget on a predicted
#' coancestry of the next generation would need a margin whose size and sign for hybrids
#' are not measured here.
#' 
#' ## Quadratic programming, when contributions are continuous {#sec-ocs-qp}
#' 
#' Where the problem genuinely is continuous (composing a synthetic, assembling a core
#' collection, setting seed proportions) it is solved as a quadratic programme (QP) rather
#' than by search: `optimal_contributions()` of @sec-subdivided, with
#' `ocs_quadprog()` adding the merit term. The example below (@tbl-ocs-qp) uses all 50 lines, with
#' $\mathbf{f}^L$ the line coancestry and, as the merit of a line, **the mean index of
#' the hybrids that use it as a parent** (`line_merit`). That is a value of the line
#' against a tester, the other pool as a whole (not the line alone), computed on the
#' known index and not on a prediction. `quadprog` is a `Suggests` package; the chunk runs only
#' where it is installed.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ocs-qp
#| eval: !expr requireNamespace("quadprog", quietly = TRUE)
#| tbl-cap: "Continuous optimal contributions on the 50 lines of the teaching scale (`ocs_quadprog()`), one row per penalty $\\lambda$, with each line capped at 20% of the pooled contribution (`upper` = 0.20). merit: $\\mathbf{c}'\\mathbf{g}$ with $g_a$ the mean index of the hybrids that have line $a$ as a parent; coancestry: $\\mathbf{c}'\\mathbf{f}^L\\mathbf{c}$; lines used: lines with $c_a > 10^{-6}$; share of pool A: total contribution of pool A. Four decimals."
pa <- as.integer(ctx$ped$a); pb <- as.integer(ctx$ped$b)
line_merit <- vapply(seq_len(ctx$n_lines),
                     function(a) mean(ctx$index[pa == a | pb == a]), numeric(1))
front_qp <- do.call(rbind, lapply(10^seq(-1, 2, length.out = 8), function(lam) {
  o <- ocs_quadprog(ctx$fL, line_merit, lambda = lam, upper = 0.20)
  stopifnot(isTRUE(all.equal(sum(o$c_i), 1, tolerance = 1e-4)),
            all(o$c_i <= 0.20 + 1e-5))
  data.frame(lambda = lam, merit = o$merit, coancestry = o$coancestry,
             n_used = sum(o$c_i > 1e-6), share_A = sum(o$c_i[ctx$pool == "A"]))
}))
knitr::kable(fmt(front_qp, 4),
             col.names = c("$\\lambda$", "merit", "coancestry", "lines used", "share of pool A"))

#' 
#' `upper = 0.20` is a share of the pooled contribution, which sums to one over the 50
#' lines, with a single margin: the QP of @sec-subdivided has no per-pool sum, and
#' the share of pool A shows what that permits (the hybrid problem requires each pool to
#' carry one half; @sec-collapse). The cap `max_use` of the discrete problem is a count of hybrids;
#' in contribution weights $w_a = k_a/(2n)$ (with $k_a$ the number of times line $a$ is a
#' parent of the $n$ selected hybrids, so $\sum_a w_a = 1$) it is $w_a \le \texttt{max\_use}/(2n)$, so `upper`
#' $= \texttt{max\_use}/(2n)$ puts the two on one scale, and `upper = 0.20` at $n$ = 60
#' corresponds to `max_use` = `r 0.20 * 2 * n_sel`. They are the same restriction in kind, an
#' operational ceiling on one line's use that is easier to defend than the $\lambda$
#' that produced it, not the same constraint: the first caps a share of a
#' continuous vector, the second a count in a discrete selection enforced in the
#' decoder (@sec-combinatorial). The chunk asserts that each solution sums to one and
#' respects the cap.
#' 
#' As $\lambda$ falls the solution concentrates on fewer lines, which the lines-used column
#' shows, down to the five lines that the 20% cap allows at least. The same mechanism makes $N_{e,\text{par}}$ a second restriction in the
#' discrete problem of @sec-choosing-recommendation; the fitness printed in @sec-ocs-constraint
#' carries only the budget (and, when set, `max_use`), not $N_{e,\text{par}}$. The merit here has no
#' correlated prediction error, so the concentration shown is the concentration of
#' the truth; the effect of selecting on predicted values, where error is correlated
#' with relatedness, is @sec-choosing-error.
#' 
#' ## What belongs in the inner loop
#' 
#' The optimiser performs on the order of $10^5$ to $10^6$ evaluations (the defaults of
#' `sel_de()` give `NP` x `itermax` =
#' `r format(prod(unlist(formals(sel_de)[c("NP", "itermax")])), big.mark = ",", scientific = FALSE)`
#' fitness calls at most), so the cost per call decides what goes into the objective
#' and what waits for validation. @sec-choosing-cost times the metrics and reports
#' that the matrix route and the line route of @sec-collapse agree to numerical
#' precision, that the line route is cheaper at $n = 200$ and above, that the two are
#' not ordered at $n = 50$ (at $N = 2{,}500$ a difference of a few microseconds in a
#' single cached run, against a timer that resolves about 1 µs), and that at
#' $N = 22{,}500$ only the line route exists: it is the route that scales, not a faster
#' call at the scale of this chapter. This chapter times nothing. What @sec-choosing-recommendation puts in the objective is $\theta$
#' (by the matrix or line route) and $N_{e,\text{par}}$; allelic richness and A-NE (accession-to-nearest-entry distance, @sec-catalogue) are
#' kept for validation of the returned plan. This chapter computes neither; where they are computed, and at
#' what cost, is @sec-choosing-cost and @sec-choosing-recommendation.
