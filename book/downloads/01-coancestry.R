#' # Coancestry, and the two matrices {#sec-coancestry}
#' 
# 01-coancestry -- standalone script of the chapter 01-coancestry.qmd
# Book: https://ederdbs.github.io/QG/01-coancestry.html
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

#' 
#' @sec-hp-popgen has already defined, in words and with the identities the book
#' leans on, identity by descent (IBD) and in state, coancestry, the self-coancestry
#' $s_i$, the molecular inbreeding coefficient $F_i$ and gene diversity
#' $GD_S = 1 - \theta_S$. @sec-hybrid-programme points here for three equations:
#' @eq-x-freq from its list of assumptions (A5), @eq-hybrid-dosage from
#' @sec-hp-cycle and @eq-f-molecular from @sec-hp-popgen. This chapter supplies that
#' computation and the contrast that justifies it. The lines are inbred, as in
#' assumption A2 of @sec-hybrid-programme, and markers are biallelic.
#' 
#' Two matrices are built from the same marker data and they are not
#' interchangeable. This book uses one, the VanRaden genomic relationship matrix
#' $\mathbf{G}$, to predict traits, and the other, the molecular coancestry
#' $\mathbf{f}$, in every coancestry-based diversity metric. That split is a
#' convention, a choice of what the diversity budget measures, not a property that
#' $\mathbf{G}$ lacks. Substituting $\mathbf{G}$ for $\mathbf{f}$ in a coancestry
#' formula fails silently: it returns a number. Over the whole candidate set that
#' number is zero, and over a subset it measures how far the subset's allele
#' frequencies have drifted from those of the candidate set; in neither case is it
#' a coancestry (@sec-why-not-g). This chapter builds both matrices, shows what the
#' substitution returns, and defines in full the matrix used for diversity in the
#' rest of the book. Where a conclusion rests on a published comparison of the
#' two kinds of matrix, the source is cited with what it does and does not say.
#' 
#' ## From line to hybrid
#' 
#' Let $\mathbf{M}^{L}$ be the $L \times m$ matrix of line genotypes ($L$ lines,
#' $m$ markers), with $M^{L}_{ak} \in \{0, 2\}$ the count of the reference allele that line $a$ carries at marker $k$.
#' Inbred lines are homozygous, so the value 1 never occurs -- residual
#' heterozygotes must be imputed or discarded beforehand.
#' 
#' The F1 hybrid between lines $a$ and $b$ -- the product of the cycle laid out in
#' @sec-hp-cycle -- receives one gamete from each parent.
#' Since both parents are homozygous, the gamete from $a$ carries $M^{L}_{ak}/2$
#' copies of the reference allele, so the row of the hybrid dosage matrix
#' $\mathbf{M}^{H}$ (one row per hybrid, $m$ columns) for the cross $(ab)$ is
#' 
#' $$
#' M^{H}_{(ab)k} \;=\; \frac{M^{L}_{ak} + M^{L}_{bk}}{2} \;\in\; \{0, 1, 2\}.
#' $$ {#eq-hybrid-dosage}
#' 
#' The value 1 appears exactly at markers where the two lines differ. Those are
#' the hybrid's heterozygous markers. In the absence of epistasis, the heterosis of
#' an F1 between two inbred lines (F1 minus mid-parent) is the sum of the
#' dominance effects $d_k$ of @sec-hp-cycle over the loci at which the F1 is
#' heterozygous [@falconer1996, ch. 14]; @sec-heterosis develops that model
#' (@eq-het-value there). Reading that sum over the heterozygous *markers* treats
#' the marker panel as the set of loci that carry $d_k$, as the combining-ability
#' example of @sec-hp-cycle does. This is an assumption of its own, not part of A5:
#' it holds for a panel only if its markers are those loci or are in complete
#' linkage disequilibrium with them. This chapter uses it here and in
#' @sec-f-diagonal, and nowhere else.
#' 
#' Predicting the hybrid's *genotype* is deterministic, not statistical. Given the
#' homozygous parents of assumption A2, it requires no further assumption -- unlike
#' its phenotype, which requires a great many.
#' 
#' From here on we work with the **within-individual reference-allele frequency**,
#' 
#' $$
#' x_{ik} \;=\; \frac{M^{H}_{ik}}{2} \;\in\; \{0,\; 0.5,\; 1\},
#' $$ {#eq-x-freq}
#' 
#' collected for the $N$ hybrids in the $N \times m$ hybrid marker matrix
#' $\mathbf{X} = \mathbf{M}^{H}/2$ (rows hybrids, columns markers). It is the
#' natural quantity for coancestry: it is the probability that an
#' allele drawn at random from individual $i$ at marker $k$ is the reference
#' allele.
#' 
## -----------------------------------------------------------------------------
ctx <- simulate_data(book_cfg)
ctx[["X"]][1:4, 1:8]

#' 
#' Rows are hybrids, columns markers. A 0.5 is a heterozygous locus. The data are
#' the teaching scale (A8, @sec-hybrid-programme): `r book_cfg[["n_pool_A"]]` +
#' `r book_cfg[["n_pool_B"]]` lines, `r book_cfg[["m"]]` markers, `r ctx[["N"]]` hybrids; every
#' number of this chapter that says "the book data" is computed on them.
#' 
#' ## The VanRaden matrix, and why it is not a coancestry {#sec-why-not-g}
#' 
#' With $p_k$ the reference-allele frequency at marker $k$ in the $N$ hybrids
#' (the $\bar p_k$ of @sec-hp-popgen with $S$ the whole candidate set, which
#' `hybdiv` also stores as the frozen base $p_{0,k}$, `ctx[["p0"]]`; the chunk of
#' @tbl-subset-sum-mc asserts the equality),
#' $\mathbf{1}$ a vector of ones of conforming length ($N$ for $\mathbf{1}\,2\mathbf{p}'$ and
#' for $\mathbf{1}'\mathbf{G}\mathbf{1}$ in @eq-g-sum-zero), and
#' $\mathbf{Z} = \mathbf{M}^{H} - \mathbf{1}\,2\mathbf{p}'$ the centred matrix,
#' 
#' $$
#' \mathbf{G} \;=\; \frac{\mathbf{Z}\mathbf{Z}'}{2\sum_{k} p_k (1-p_k)}.
#' $$ {#eq-vanraden-g}
#' 
#' This is the form of VanRaden's first parametrisation [@vanraden2008], centred
#' here on the frequencies of the scored hybrids themselves. That centring is this
#' book's construction, not claimed to be @vanraden2008's, whose abstract states
#' that estimating genomic inbreeding coefficients requires accurate allele
#' frequencies in the base population (@sec-era-step7 says the same). The matrix
#' estimates realised additive relationship and is the one used in genomic best
#' linear unbiased prediction (GBLUP) of additive effects; it does not represent
#' the dominance of @sec-heterosis. It is implemented as
#' `vanraden_G()`, which takes the 0/1/2 dosage matrix $\mathbf{M}^{H}$, not the
#' 0/0.5/1 matrix $\mathbf{X}$ that `molecular_coancestry()` takes, and returns a
#' list holding $\mathbf{G}$, $\mathbf{Z}$ and $\mathbf{p}$. Its signature:
#' 
## -----------------------------------------------------------------------------
args(vanraden_G)

#' 
#' Now what the substitution returns. Centring on $2\mathbf{p}$ uses frequencies
#' from the scored population itself, so every column of $\mathbf{Z}$ sums to zero:
#' 
#' $$
#' \mathbf{Z}'\mathbf{1} = \mathbf{0}
#' \quad\Longrightarrow\quad
#' \mathbf{1}'\mathbf{G}\mathbf{1}
#' \;=\; \frac{\lVert \mathbf{Z}'\mathbf{1}\rVert^2}{2\sum_k p_k (1-p_k)}
#' \;=\; 0 .
#' $$ {#eq-g-sum-zero}
#' 
#' The sum of **all** elements of $\mathbf{G}$ is identically zero. The group
#' coancestry $\theta_S$ of a set $S$ of $n$ individuals, the mean of all $n^2$
#' entries of $\mathbf{f}$ over $S$ with the diagonal included (@sec-hp-ibd), is
#' $\theta_S = n^{-2}\,\mathbf{1}'\mathbf{f}_{SS}\mathbf{1}$, with $\mathbf{f}$
#' the matrix of @sec-f-molecular. $\mathbf{G}$ is on the relationship scale, twice
#' a coancestry, so substituting it gives $\theta_S = (2n^2)^{-1}\,
#' \mathbf{1}'\mathbf{G}_{SS}\mathbf{1}$ (`theta_S_on_G` in @tbl-g-sums, for $S$ the whole
#' population). That is zero, and the status number $N_s = 1/(2\theta_S)$
#' [@lindgren1997] diverges on $\mathbf{G}$. On $\mathbf{f}$ it does not diverge,
#' but it is not a head count either: at biallelic loci $\theta_S \in [1/2, 1]$
#' and so $N_s \in [1/2, 1]$ for every set (@sec-hp-drift, @sec-ns), a monotone rescaling of
#' $\theta_S$:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-g-sums
#| tbl-cap: "Quantities computed on the VanRaden matrix $\\mathbf{G}$ of the whole population: total sum, $\\theta_S$ and $N_s$ obtained by substituting $\\mathbf{G}$ for $\\mathbf{f}$, and the smallest element of $\\mathbf{G}$. Values to four significant digits."
G <- ctx[["G"]]
g_sums <- c(sum_G        = sum(G),
            theta_S_on_G = mean(G) / 2,
            Ns_on_G      = 1 / (2 * mean(G) / 2),
            min_G        = min(G))
knitr::kable(data.frame(Quantity = paste0("`", names(g_sums), "`"),
                        Value = vapply(g_sums, format, "", digits = 4)),
             row.names = FALSE, align = "lr")
N <- nrow(G)
# 1'G1 = 0 up to round-off: worst-case rounding of a sum of N^2 terms
tol_sum_G <- N^2 * .Machine$double.eps * sum(abs(G))
stopifnot(abs(sum(G)) < tol_sum_G)

#' 
#' The sum is zero in exact arithmetic. The `sum_G` of @tbl-g-sums is floating-point
#' residue, and `Ns_on_G` is the reciprocal of that residue: its magnitude and
#' sign carry no information about the data. The zero itself is not a rounding
#' artefact to be worked around; it is what centring means.
#' 
#' On $\mathbf{f}$ the same quantity is finite and inside the stated interval, for
#' the whole population and for random subsets (@tbl-ns-on-f):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-ns-on-f
#| tbl-cap: "Status number $N_s = 1/(2\\theta_S)$ computed on $\\mathbf{f}$: the whole population, and the smallest and largest value over 1000 random subsets of the $N$ hybrids, each of size drawn uniformly from 2 to $N$. Book data."
Ns_all <- status_number(seq_len(N), ctx)
set.seed(3)
Ns_sub <- vapply(seq_len(1000), function(r)
  status_number(sample(N, sample(2:N, 1)), ctx), numeric(1))
Ns_tab <- fmt(c(Ns_all = Ns_all, min_Ns_subsets = min(Ns_sub), max_Ns_subsets = max(Ns_sub)))
knitr::kable(data.frame(Quantity = paste0("`", names(Ns_tab), "`"), Value = unname(Ns_tab)),
             row.names = FALSE, align = "lr")
stopifnot(Ns_all >= 0.5, Ns_all <= 1, Ns_sub >= 0.5, Ns_sub <= 1)

#' 
#' In a *subset* $S$ of size $n$ the sum is not zero. Because $\mathbf{G}$ is a
#' Gram matrix, $\mathbf{1}_S'\mathbf{G}\mathbf{1}_S = \lVert
#' \mathbf{Z}'\mathbf{1}_S\rVert^2 / (2\sum_k p_k (1-p_k)) \ge 0$, with
#' $\mathbf{1}_S$ the indicator vector of $S$, so a subset sum
#' is never negative, even though individual off-diagonal elements are (`min_G`
#' in @tbl-g-sums). For $S$ drawn at random without replacement from the $N$ hybrids, the
#' finite-population sampling variance of a total gives
#' $\mathrm{E}[\mathbf{1}_S'\mathbf{G}\mathbf{1}_S] = n\,\frac{N-n}{N-1}\,
#' \overline{G}_{ii}$, with $\overline{G}_{ii}$ the mean diagonal: the factor
#' $n(N-n)/(N-1)$ is not a function of $n/N$ alone, and the expectation returns to
#' zero at $n = N$.
#' 
#' The realised subset sum, not only its expectation, has a closed form. With
#' $p_{S,k}$ the allele frequency of $S$ at marker $k$ (the $\bar p_k$ of
#' @sec-hp-popgen for the set $S$), $\mathbf{Z}'\mathbf{1}_S$ has $k$-th element
#' $2n(p_{S,k} - p_k)$, so for every $S$
#' 
#' $$
#' \frac{\mathbf{1}_S'\mathbf{G}\mathbf{1}_S}{2n^2}
#' \;=\; \frac{\sum_k (p_{S,k} - p_k)^2}{\sum_k p_k(1-p_k)},
#' \qquad p_k = p_{0,k}.
#' $$ {#eq-g-subset-drift}
#' 
#' The left-hand side is what substituting $\mathbf{G}$ for $\mathbf{f}$ in
#' $\theta_S$ returns. The right-hand side is a drift measure: the squared
#' displacement of the subset's allele frequencies from the frozen base,
#' standardised by the base heterozygosity. It is the ratio-of-sums counterpart of
#' $F_{drift}$ (@sec-hp-inbreeding), which averages the per-marker ratios
#' $(p_{S,k} - p_{0,k})^2 / (p_{0,k}q_{0,k})$ instead. At $S$ the whole candidate
#' set both are zero, so the zero of @tbl-g-sums is the drift of the base from
#' itself. On a subset, $\mathbf{G}$ therefore measures something well defined,
#' the drift lens of @sec-genomic-era, and it is not a coancestry of the subset: it
#' has no floor set by identity in state, and it is not the $\theta_S$ on which
#' $GD_S$ and $N_s$ are built. @tbl-subset-sum-mc checks the expectation by Monte
#' Carlo at a fixed $n$; its chunk also asserts that `ctx[["G"]]` is
#' @eq-vanraden-g centred on `ctx[["p0"]]` and that @eq-g-subset-drift holds on
#' 200 random subsets.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-subset-sum-mc
#| tbl-cap: "Expected $\\mathbf{1}_S'\\mathbf{G}\\mathbf{1}_S$ for a random subset of fixed size $n = 100$: Monte Carlo mean over 20000 draws, the formula $n\\,(N-n)/(N-1)\\,\\overline{G}_{ii}$, with $N$ the number of hybrids and $\\overline{G}_{ii}$ the mean diagonal of $\\mathbf{G}$, and the Monte Carlo standard error of the mean. Book data."
set.seed(1)
S_sum <- vapply(seq_len(1000), function(r) {
  S <- sample(N, sample(2:(N - 1), 1))
  sum(G[S, S, drop = FALSE])
}, numeric(1))
stopifnot(min(S_sum) > -1e-8)                  # Gram matrix: 1_S'G1_S >= 0

# E[1_S'G1_S] = n (N - n)/(N - 1) mean(diag G), at fixed n = 100: Monte Carlo
n100 <- 100
set.seed(11)
S100 <- vapply(seq_len(20000), function(r) {
  S <- sample(N, n100)
  sum(G[S, S, drop = FALSE])
}, numeric(1))
E100 <- n100 * (N - n100) / (N - 1) * mean(diag(G))
se100 <- sd(S100) / sqrt(length(S100))
mc_tab <- fmt(c(mean_MC = mean(S100), formula = E100, se = se100))
knitr::kable(data.frame(Quantity = paste0("`", names(mc_tab), "`"), Value = unname(mc_tab)),
             row.names = FALSE, align = "lr")
stopifnot(abs(mean(S100) - E100) < 4 * se100)
# the expectation from the mean diagonal and mean off-diagonal element;
# it equals E100 exactly because sum(G) = 0
E100_exact <- n100 * mean(diag(G)) +
  n100 * (n100 - 1) * (sum(G) - sum(diag(G))) / (N * (N - 1))
stopifnot(isTRUE(all.equal(E100_exact, E100, tolerance = 1e-12)))

# G is @eq-vanraden-g centred on the frozen base p0 = ctx[["p0"]], and
# @eq-g-subset-drift holds on every subset
p0 <- ctx[["p0"]]
Z0 <- 2 * ctx[["X"]] - matrix(2 * p0, N, length(p0), byrow = TRUE)
stopifnot(isTRUE(all.equal(colMeans(ctx[["X"]]), p0, tolerance = 1e-12)),
          isTRUE(all.equal(G, tcrossprod(Z0) / (2 * sum(p0 * (1 - p0))),
                           tolerance = 1e-12)))
den_G <- 2 * sum(p0 * (1 - p0))
set.seed(5)
for (r in seq_len(200)) {
  S  <- sample(N, sample(2:N, 1))
  n  <- length(S)
  pS <- colMeans(ctx[["X"]][S, , drop = FALSE])
  # worst-case rounding: (n^2 + m) eps times the same sum taken over |Z|
  tol_S <- (n^2 + ncol(Z0)) * .Machine$double.eps *
    sum(colSums(abs(Z0[S, , drop = FALSE]))^2) / den_G / (2 * n^2)
  stopifnot(abs(sum(G[S, S]) / (2 * n^2) -
                  sum((pS - p0)^2) / sum(p0 * (1 - p0))) <= tol_S)
}
# a centring shifted by delta at every marker gives 1'G1 = 4 N^2 m delta^2 / den_G,
# so a shift of delta_shift already fails the bound tol_sum_G
delta_shift <- signif(2 * sqrt(tol_sum_G * den_G / (4 * N^2 * ncol(Z0))), 1)
stopifnot(abs(sum(tcrossprod(Z0 - 2 * delta_shift) / den_G)) > tol_sum_G)

#' 
#' ::: {.callout-important}
#' ## What the substitution measures, and what the book chooses
#' 
#' $\mathbf{G}$ measures relatedness relative to the frequencies it is centred on,
#' here those of the $N$ candidates, $p_{0,k}$. Indexed by a subset $S$ it keeps
#' that reference: @eq-g-subset-drift reads the subset against the candidate set,
#' as $F_{drift}$ does. What it is not is a coancestry. Over the set that fixed its
#' centring its total is zero by construction (@eq-g-sum-zero), and on a subset
#' its quadratic form measures allele-frequency drift from the candidate set, not
#' identity in state. So $\theta_S$, $GD_S = 1 - \theta_S$, $N_s$ and the
#' $\alpha$ budget built on them cannot be computed from it. Constraining
#' $\tfrac12\mathbf{c}'\mathbf{G}\mathbf{c}$ constrains drift (@sec-genomic-era),
#' the lens that a constraint on $\theta_S$ from $\mathbf{f}$ does not pin.
#' Restricting $\mathbf{G}$ to prediction is therefore this book's choice of lens
#' for its diversity budget, not a demonstrated incapacity of $\mathbf{G}$ to carry
#' information about diversity. The reference that $\mathbf{f}$ uses is of a
#' different kind, and @sec-f-molecular states what it is and what it is not.
#' :::
#' 
#' ## Molecular coancestry {#sec-f-molecular}
#' 
#' Malécot's coancestry [@malecot1948] between $i$ and $j$ is the probability that
#' two alleles, one drawn from each individual at the same locus, are identical by
#' descent relative to a base population (@sec-hp-ibd). Replacing identity *by
#' descent* with identity *in state* -- which is what markers actually observe --
#' yields molecular coancestry [@caballero2002, p. 291]:
#' 
#' $$
#' f_{ij} \;=\; \frac{1}{m}\sum_{k=1}^{m}
#' \Big[\, x_{ik}\,x_{jk} \;+\; (1-x_{ik})(1-x_{jk}) \,\Big].
#' $$ {#eq-f-molecular}
#' 
#' The first term is the probability that both sampled alleles are the reference
#' allele; the second, that both are the alternative. Three properties follow
#' immediately:
#' 
#' - $f_{ij} \in [0, 1]$ always. **A negative value is a symptom of the wrong
#'   matrix.**
#' - Self-coancestry, the diagonal element of $\mathbf{f}$, is $s_i = f_{ii} =
#'   (1 + F_i)/2$ (@sec-hp-ibd), with $F_i$ the molecular inbreeding coefficient
#'   that @sec-hp-inbreeding defines as the fraction of markers at which $i$ is
#'   homozygous and checks on every hybrid. From @eq-f-molecular,
#'   $f_{ii} = m^{-1}\sum_k [x_{ik}^2 + (1 - x_{ik})^2]$, and the bracket is 1 at a
#'   homozygous marker and 1/2 at a heterozygous one, which gives the identity; the
#'   chunk of @tbl-diagonal repeats the check on this chapter's data. $F_i$ is an
#'   individual quantity, not the population-level $F_{hom}$
#'   of @sec-hp-inbreeding. For a fully heterozygous F1, $s_i = 0.5$.
#' - No centring and no scaling: no constant in $\mathbf{f}$ is estimated from
#'   the set being measured. This is not the same as having no reference, as the
#'   paragraph "What the scale of $\mathbf{f}$ is" below states.
#' 
#' **What the scale of $\mathbf{f}$ is.** $f_{ij}$ is identity in state, not an
#' unbiased estimate of the identity-by-descent coancestry. @caballero2002
#' [p. 292] state that molecular coancestry gives exactly the same results as
#' pedigree coancestry if there is "an infinite number of loci in the base
#' population with all the alleles in each locus being different". That is a
#' sufficient condition, and biallelic markers cannot satisfy it. For other cases
#' they relate the two, $1 - f_{\text{mol}} = (1 - \sum p^2)(1 - f_{\text{ped}})$, with
#' $f_{\text{mol}}$ the molecular and $f_{\text{ped}}$ the genealogical coancestry and the sum
#' running over the base-population frequencies $p$ of the alleles at a locus; they
#' attribute the relation to @caballero2000 and add that "the use of this
#' transformation is not without problems". @eding2001 report in their abstract a
#' bias from alleles alike in state in the founder population. Under the
#' assumptions declared in @sec-hp-ibd for @eq-hp-ibs-ibd (neutral, unlinked loci,
#' no mutation, a base population with allele frequencies $p_{b,k}$),
#' $\mathbb{E}[f_{ij}]$ is the pedigree coancestry $A_{ij}/2$ plus
#' $(1 - A_{ij}/2)$ times the base-population floor
#' $m^{-1}\sum_k (p_{b,k}^2 + q_{b,k}^2) \ge 1/2$: their relation with
#' $f_{\text{ped}} = A_{ij}/2$, written per biallelic marker and averaged over markers,
#' which @sec-hp-ibd derives and checks. Unrelated individuals are therefore not
#' expected at 0 but at the floor of their base. The level of $\mathbf{f}$ is set
#' by the allele frequencies of the
#' marker panel: the same individuals scored on another panel have another mean
#' $\mathbf{f}$. This is why, as in @sec-hp-ibd, $\mathbf{f}$ is read as a
#' comparison between sets measured on the same markers, and is not an absolute
#' coancestry. What the construction avoids is a centring constant estimated from
#' the scored set, which is what makes the total of $\mathbf{G}$ over that set
#' zero (@sec-why-not-g).
#' 
#' ### Computable form
#' 
#' Computed literally, with interpreted loops over pairs and markers, the double
#' sum of @eq-f-molecular costs $O(N^2 m)$ scalar operations for the $N \times N$
#' matrix. Expanding,
#' 
#' $$
#' \sum_k \big[x_{ik}x_{jk} + (1-x_{ik})(1-x_{jk})\big]
#' = 2\sum_k x_{ik}x_{jk} \;-\; \sum_k x_{ik} \;-\; \sum_k x_{jk} \;+\; m,
#' $$
#' 
#' so, in matrix form,
#' 
#' $$
#' \mathbf{f} \;=\; \frac{1}{m}\Big( 2\,\mathbf{X}\mathbf{X}'
#' \;-\; \mathbf{X}\mathbf{1}\mathbf{1}' \;-\; \mathbf{1}\mathbf{1}'\mathbf{X}' \;+\; m\,\mathbf{J} \Big),
#' $$ {#eq-f-matrix}
#' 
#' with $\mathbf{1}$ a vector of ones of conforming length ($m$ or $N$; written
#' $\mathbf{1}_m$ or $\mathbf{1}_N$ where the length matters) and
#' $\mathbf{J} = \mathbf{1}_N\mathbf{1}_N'$ the $N \times N$ matrix of ones. This is
#' a single matrix product. It is still $O(N^2 m)$ -- the same order and cost as
#' building $\mathbf{G}$ -- and the gain over the literal sum is the constant
#' factor of an optimised Basic Linear Algebra Subprograms (BLAS) product, not a lower order.
#' 
## -----------------------------------------------------------------------------
cat(deparse(molecular_coancestry), sep = "\n")

#' 
#' @tbl-f-summary summarises the resulting $\mathbf{f}$ on the book data.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-f-summary
#| tbl-cap: "Summary of the molecular coancestry $\\mathbf{f}$ of the book data: minimum, maximum, mean of the diagonal and mean of the off-diagonal."
f <- ctx[["f"]]
f_tab <- fmt(c(minimum       = min(f),
               maximum       = max(f),
               diagonal_mean = mean(diag(f)),
               offdiag_mean  = mean(f[upper.tri(f)])))
knitr::kable(data.frame(Quantity = paste0("`", names(f_tab), "`"), Value = unname(f_tab)),
             row.names = FALSE, align = "lr")
X <- ctx[["X"]]
m <- ncol(X)
f_sum <- matrix(0, 5, 5)                       # literal double sum, 5 x 5
for (i in 1:5) for (j in 1:5)
  f_sum[i, j] <- mean(X[i, ] * X[j, ] + (1 - X[i, ]) * (1 - X[j, ]))
stopifnot(min(f) >= 0, max(f) <= 1,
          isTRUE(all.equal(f[1:5, 1:5], f_sum, tolerance = 1e-12)),
          isTRUE(all.equal(f, tcrossprod(cbind(X, 1 - X)) / m, tolerance = 1e-12)))

#' 
#' Everything in @tbl-f-summary is inside $[0, 1]$, as it must be.
#' 
#' The level of $\mathbf{f}$ is the panel floor, a quantity distinct from the
#' base-population floor of @eq-hp-ibs-ibd. Summing @eq-f-molecular over all
#' $N^2$ pairs at marker $k$ gives $N^2 (p_k^2 + q_k^2)$ exactly, with $p_k$ the
#' frequency in the $N$ hybrids, so the mean of all entries of $\mathbf{f}$ is the
#' panel floor $m^{-1}\sum_k (p_k^2 + q_k^2)$ -- the $\theta_S$ of @eq-hp-gd
#' with $S$ the whole candidate set -- which uses the frequencies of
#' these $N$ hybrids and not those of a base population (it is an identity of
#' the set, not a measurement of the base-population floor), and the off-diagonal mean differs
#' from it only by the diagonal. Recomputing $\mathbf{f}$ on the same hybrids with a
#' subset of the markers moves it (@tbl-panel-floor):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-panel-floor
#| tbl-cap: "Panel floor $m^{-1}\\sum_k (p_k^2 + q_k^2)$, with $p_k$ the frequency in the $N$ hybrids, the off-diagonal mean of $\\mathbf{f}$ on all markers, and the off-diagonal mean recomputed on the markers with minor allele frequency above 0.30 and below 0.15."
p <- colMeans(X)
floor_p <- mean(p^2 + (1 - p)^2)
offdiag_mean <- function(f) mean(f[upper.tri(f)])
maf <- pmin(p, 1 - p)
pf_tab <- fmt(c(floor           = floor_p,
                offdiag_mean    = offdiag_mean(f),
                offdiag_maf_gt_30 = offdiag_mean(molecular_coancestry(X[, maf > 0.3, drop = FALSE])),
                offdiag_maf_lt_15 = offdiag_mean(molecular_coancestry(X[, maf < 0.15, drop = FALSE]))))
knitr::kable(data.frame(Quantity = paste0("`", names(pf_tab), "`"), Value = unname(pf_tab)),
             row.names = FALSE, align = "lr")
stopifnot(floor_p >= 0.5, min(f) > 0.5,
          isTRUE(all.equal(mean(f), floor_p, tolerance = 1e-12)),
          # off-diagonal mean from the all-entries mean and the diagonal
          isTRUE(all.equal(offdiag_mean(f),
                           (N^2 * floor_p - N * mean(diag(f))) / (N * (N - 1)),
                           tolerance = 1e-12)))

#' 
#' Despite its name the panel floor is a mean, not a lower bound: the smallest
#' entry of $\mathbf{f}$, `r fmt(min(f))` (@tbl-f-summary), lies below it. The
#' two marker classes of @tbl-panel-floor (`r sum(maf > 0.3)` and
#' `r sum(maf < 0.15)` markers) are chosen on the frequencies of these same
#' hybrids, so the move is by construction: a marker with minor allele frequency
#' above 0.30 contributes less than $0.3^2 + 0.7^2 = 0.58$ to the floor, and one
#' below 0.15 more than $0.15^2 + 0.85^2 = 0.745$. The table shows that the level
#' of $\mathbf{f}$ follows the frequencies of the panel; it does not measure how
#' far a panel chosen independently of these hybrids would move it.
#' 
#' ### Reading the diagonal {#sec-f-diagonal}
#' 
#' The diagonal cannot fall below 0.5, the value of a hybrid heterozygous at
#' *every* marker. The excess above 0.5 is $s_i - 0.5 = F_i/2$: half the
#' fraction of markers at which the two parent lines carry the same allele. At
#' those markers the F1 is homozygous. If the markers are the loci that carry
#' $d_k$ (the assumption stated with @eq-hybrid-dosage), they contribute, in the
#' absence of epistasis, no dominance effect to heterosis.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-diagonal
#| tbl-cap: "The mean diagonal $\\bar s$ of $\\mathbf{f}$, the molecular inbreeding $\\bar F = 2\\bar s - 1$, the observed heterozygosity $H_o = 2(1 - \\bar s)$ (row `heterozygous_fraction`), and one minus the mean coancestry between a pool-A and a pool-B line."
fd <- mean(diag(ctx[["f"]]))
F_i <- rowMeans(X != 0.5)                      # molecular inbreeding F_i
stopifnot(isTRUE(all.equal(diag(f), (1 + F_i) / 2, tolerance = 1e-12)))
# heterozygous fraction = 1 - mean(F_i) = 1 - mean coancestry between A and B lines
fL <- ctx[["fL"]]
fL_AB <- mean(fL[ctx[["pool"]] == "A", ctx[["pool"]] == "B"])
stopifnot(isTRUE(all.equal(2 * (1 - fd), 1 - mean(F_i), tolerance = 1e-12)),
          isTRUE(all.equal(2 * (1 - fd), 1 - fL_AB, tolerance = 1e-12)))
diag_tab <- fmt(c(diagonal_mean         = fd,
                  molecular_F           = 2 * fd - 1,     # s_i = (1 + F_i) / 2
                  heterozygous_fraction = 2 * (1 - fd),
                  one_minus_fL_AB       = 1 - fL_AB))
knitr::kable(data.frame(Quantity = paste0("`", names(diag_tab), "`"), Value = unname(diag_tab)),
             row.names = FALSE, align = "lr")

#' 
#' The `heterozygous_fraction` of @tbl-diagonal is the observed heterozygosity
#' $H_o$ of @sec-hp-popgen, the fraction of heterozygous markers averaged over the
#' hybrids: $H_o = 2(1 - \bar s)$, with $\bar s$ the mean
#' diagonal, that is $1 - \bar F$ with $\bar F$ the mean molecular $F_i$. On the
#' complete A $\times$ B factorial of inbred lines (assumption A2) it equals one
#' minus the mean coancestry between a pool-A and a pool-B line,
#' $1 - \bar f^{L}_{AB}$, because $F_{(ab)} = f^{L}_{ab}$ for every cross
#' (@sec-hp-inbreeding); this is an identity of the realised factorial, not an
#' expectation, and its value is a property of the pools actually drawn. Its
#' *expectation* does not depend on how far apart the heterotic pools are, provided
#' the pools diverge neutrally from a common ancestral population in the
#' Balding-Nichols model [@balding1995], with divergence parameter $F_{BN}$ (`fst` in the code).
#' Given the ancestral frequency $p^{*}_k$ (@eq-balding-nichols, stated later, in
#' @sec-simulating-crosses; a quantity of
#' the draw, never observed, and not the frozen base $p_{0,k}$ of the candidate
#' set) the two pools' frequencies are
#' independent, each with mean $p^{*}_k$, so the F1 is heterozygous at marker $k$
#' with expected probability $2p^{*}_k(1 - p^{*}_k)$ whatever $F_{BN}$.
#' Equivalently, $\mathbb{E}[\bar f^{L}_{AB}] = m^{-1}\sum_k (p^{*2}_k + q^{*2}_k)$,
#' with $q^{*}_k = 1 - p^{*}_k$: between the pools, @eq-hp-ibs-ibd holds with
#' $A_{ij} = 0$ and the ancestral population as its base, $p_{b,k} = p^{*}_k$
#' (checked on the book data at the end of this section). The
#' same is not claimed here for two lines of one pool, which share that pool's
#' drift. On the factorial $H_o = GD_T + GD_{BS}$ (@sec-hp-popgen), so in
#' expectation what $GD_{BS}$ gains, $GD_T$ loses (@sec-heterosis-identity,
#' @sec-heterosis-flat); in a single draw the two changes need not cancel.
#' @sec-simulating-crosses measures $H_o$ across a grid of $F_{BN}$, one simulated
#' pair of pools per point, and over replicate pairs of pools at the two ends of
#' the grid. One draw per point cannot separate a flat line from a small trend
#' there; the replicate means and the expectation carry the flatness. Nothing is
#' claimed here for divergence that is not neutral.
#' 
## -----------------------------------------------------------------------------
# p*_k of @eq-balding-nichols is a parameter of the draw that simulate_lines()
# does not return. Redraw it from the same stream, then assert that continuing
# the stream as @eq-balding-nichols does reproduces the lines exactly, so the
# redraw cannot drift silently from the function.
set.seed(book_cfg[["seed"]])
p_star <- runif(book_cfg[["m"]], 0.05, 0.95)
bn <- function(p, F_BN) rbeta(length(p), p * (1 - F_BN) / F_BN, (1 - p) * (1 - F_BN) / F_BN)
pA <- bn(p_star, book_cfg[["fst"]])
pB <- bn(p_star, book_cfg[["fst"]])
draw <- function(n, p) matrix(2 * rbinom(n * length(p), 1, rep(p, each = n)), nrow = n)
L_re <- rbind(draw(book_cfg[["n_pool_A"]], pA), draw(book_cfg[["n_pool_B"]], pB))
L_b <- simulate_lines(book_cfg)                # reseeds itself: call it after the redraw
stopifnot(identical(L_re, L_b))

# fL_AB is exactly the marker mean of pA_hat pB_hat + qA_hat qB_hat over the
# realised pool frequencies; given p*, each term has expectation p*^2 + q*^2 and
# the terms are independent across markers, so their s.d. / sqrt(m) is the s.e.
pA_hat <- colMeans(L_b[ctx[["pool"]] == "A", , drop = FALSE] / 2)
pB_hat <- colMeans(L_b[ctx[["pool"]] == "B", , drop = FALSE] / 2)
floor_k <- p_star^2 + (1 - p_star)^2
d_k <- pA_hat * pB_hat + (1 - pA_hat) * (1 - pB_hat) - floor_k
floor_star <- mean(floor_k)
z_star <- (fL_AB - floor_star) / (sd(d_k) / sqrt(length(d_k)))
stopifnot(isTRUE(all.equal(fL_AB, floor_star + mean(d_k), tolerance = 1e-12)),
          abs(z_star) < 4)

#' 
#' On the book data $\bar f^{L}_{AB}$ = `r fmt(fL_AB)` against the base-population
#' floor at $p^{*}_k$, `r fmt(floor_star)`: the difference is `r fmt(z_star, 2)`
#' standard errors. That floor is not the panel floor of
#' @tbl-panel-floor, `r fmt(floor_p)`, which uses the frequencies of the hybrids
#' themselves.
#' 
#' ## `f` is not an ad hoc substitute
#' 
#' Two published lines of work use this matrix, or an affine function of it, to
#' manage diversity. This section reports what each says, and what each says
#' against it, because it is otherwise easy to read $\mathbf{f}$ as "the thing we
#' used because $\mathbf{G}$ broke".
#' 
#' @nejatijavaremi1997 proposed the *allelic-similarity*
#' method, $f_{ij} = \tfrac{1}{4}\sum_{r=1}^{2}\sum_{r'=1}^{2}\delta_{rr'}$ at one
#' locus, with $\delta_{rr'} = 1$ when the $r$-th allele of $i$ equals the $r'$-th
#' of $j$ (the formula as reproduced by @gomezromano2016, p. 3, with other index
#' letters; $k$ stays the marker index here). At a biallelic locus that is
#' the term in brackets of @eq-f-molecular, so the genome-wide mean over loci is
#' the identity-by-state average of @eq-f-molecular.
#' 
#' @gomezromano2016, in their discussion, compare this matrix with
#' matrices built from the cross-product of centred genotype scores, normalised or
#' not by the allele frequency. They report that the values of such relationship
#' estimates "range from -1 to x, where x can be substantially larger than 1", so
#' that they can lie outside the interval $[0, 1]$ valid for a coefficient of
#' coancestry, and in the next sentence that "estimates of the average coancestry
#' across the whole genome tend to be within the valid range" but that this may not
#' hold for a small region with few genotyped single-nucleotide polymorphisms (SNPs). They add two objections: the
#' cross-product of centred scores gives a pair homozygous for the minor allele a
#' higher relationship than a pair homozygous for the most frequent allele, so
#' carriers of rare alleles would be penalised in the optimisation, and centring
#' makes the matrix non-invertible. For the allelic-similarity method they say that
#' it has a "natural" interpretation in relation to the definition of coancestry,
#' and that positive definiteness should hold; in the sentences that follow (p. 12)
#' they add that "in practice", with genotypes missing for some SNPs, the matrix
#' can be non-positive definite, and that its inverse may not exist, for instance
#' when two sibs inherit the same haplotypes for a region from their common parent
#' or when fewer SNPs than candidates are used. The guarantee of staying in
#' $[0, 1]$ for $\mathbf{f}$ is the present book's inference from
#' @eq-f-molecular, whose terms are probabilities, not a statement of the paper.
#' The zero total of @eq-g-sum-zero is not a range violation. It comes from
#' centring on the sample frequencies and it implies
#' $\mathbf{G}\mathbf{1} = \mathbf{Z}(\mathbf{Z}'\mathbf{1})/(2\sum_k p_k(1-p_k))
#' = \mathbf{0}$, so $\mathbf{G}$ is singular, which is the non-invertibility the
#' authors name for centred matrices. Invertibility does not separate the two
#' matrices on this book's data. Every hybrid row of $\mathbf{X}$ is the mean of
#' its two parent lines' rows, so $\mathrm{rank}(\mathbf{f})$ cannot exceed the
#' number of parent lines (@eq-era-rank): here `r ctx[["n_lines"]]` lines against
#' `r ctx[["N"]]` hybrids. $\mathbf{f}$ is singular as well, and
#' @tbl-era-centering-vs-structure measures $\mathrm{rank}(\mathbf{G})$ one below
#' $\mathrm{rank}(\mathbf{f})$ on the same data: centring costs one dimension, the
#' factorial structure all the others.
#' 
#' The same matrix arrives, up to a fixed affine map, from a second direction.
#' @meuwissen2020 (p. 3), citing @toro2014, state that using 0.5 as the base
#' frequency for all loci, instead of the base-generation frequency (their
#' $p_{0,k}$; in this book the frozen base $p_{0,k}$, `ctx[["p0"]]`, takes that
#' role), gives a relationship matrix -- written there $\mathbf{G}_{VR0.5}$ (p. 3)
#' and $\mathbf{G}_{0.5}$ (pp. 4 and 6), and here $\mathbf{G}_{0.5}$ -- that is
#' "proportional to homozygosity and molecular coancestry". The paper gives no formula or normalisation for it: the map of
#' @eq-g05 is derived in this chapter. With the 0/1/2 coding of @eq-hybrid-dosage,
#' $2\sum_k p_k(1-p_k) = m/2$ at $p_k = 0.5$ and
#' 
#' $$
#' \mathbf{G}_{0.5} \;=\; \frac{(\mathbf{M}^{H} - \mathbf{1}_N\mathbf{1}_m')
#' (\mathbf{M}^{H} - \mathbf{1}_N\mathbf{1}_m')'}{m/2}
#' \;=\; 4\,\mathbf{f} - 2\,\mathbf{J},
#' $$ {#eq-g05}
#' 
#' with $\mathbf{J}$ as in @eq-f-matrix. $\mathbf{G}_{0.5}$ is
#' therefore an affine function of $\mathbf{f}$, not $\mathbf{f}$ itself: its
#' entries lie in $[-2, 2]$, negative exactly where $f_{ij} < 0.5$; on the book data
#' every $f_{ij}$ exceeds $0.5$, so every entry in @tbl-g05-range is positive. For a vector of contributions
#' $\mathbf{c}$ with $\mathbf{1}'\mathbf{c} = 1$, $\mathbf{c}'\mathbf{J}\mathbf{c} =
#' 1$ and $\mathbf{c}'\mathbf{G}_{0.5}\mathbf{c} = 4\,\mathbf{c}'\mathbf{f}\mathbf{c}
#' - 2$, so under that normalisation the two matrices order selections
#' identically. The source's "proportional" holds for $\mathbf{f} - \tfrac12\mathbf{J}$,
#' of which $\mathbf{G}_{0.5}$ is four times; for $\mathbf{f}$ itself the map is
#' affine. Replacing $2p_k$ with $1$ removes the population-dependent term
#' that forced $\mathbf{1}'\mathbf{G}\mathbf{1} = 0$.
#' 
#' The constant that @eq-g05 subtracts from $\mathbf{f}$ is one half,
#' $\mathbf{G}_{0.5} = 4(\mathbf{f} - \tfrac12\mathbf{J})$. One half is the
#' base-population floor of @eq-hp-ibs-ibd for a base at $p_{b,k} = 0.5$ at every
#' marker, since then $p_{b,k}^2 + q_{b,k}^2 = 1/2$: the 0.5 that replaces the
#' centring frequency in @eq-g05 enters @eq-hp-ibs-ibd as the base frequency
#' $p_{b,k}$. It is a convention fixed in advance, not an estimate from the set
#' being measured, so $\mathbf{1}'\mathbf{G}_{0.5}\mathbf{1}$ is not forced to
#' zero: summing @eq-g05 gives
#' $\mathbf{1}'\mathbf{G}_{0.5}\mathbf{1} = (2N^2/m)\sum_k (2p_k - 1)^2$, which
#' vanishes only if every $p_k = 0.5$ in the $N$ hybrids, whereas
#' $\mathbf{1}'\mathbf{G}\mathbf{1}$ vanishes on every panel. For unrelated
#' individuals the expected $f_{ij}$ is the floor of their actual base
#' (@eq-hp-ibs-ibd), at least $1/2$ and equal to it only if every
#' $p_{b,k} = 0.5$, so $\mathbf{G}_{0.5}$ is not expected to be zero for unrelated
#' individuals either.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-g05-range
#| tbl-cap: "Smallest and largest entry of $\\mathbf{G}_{0.5} = 4\\mathbf{f} - 2\\mathbf{J}$ (@eq-g05), the VanRaden matrix centred at 0.5, on the book data."
G05 <- tcrossprod(2 * X - 1) / (m / 2)         # M^H - 11' = 2X - 1
set.seed(2)
c_vec <- runif(N); c_vec <- c_vec / sum(c_vec)
stopifnot(min(f) > 0.5, all(abs(G05) <= 2),
          isTRUE(all.equal(G05, 4 * f - 2, tolerance = 1e-12)),
          isTRUE(all.equal(drop(crossprod(c_vec, G05 %*% c_vec)),
                           4 * drop(crossprod(c_vec, f %*% c_vec)) - 2,
                           tolerance = 1e-12)))
g05_tab <- fmt(c(minimum = min(G05), maximum = max(G05)))
knitr::kable(data.frame(Quantity = paste0("`", names(g05_tab), "`"), Value = unname(g05_tab)),
             row.names = FALSE, align = "lr")

#' 
#' So, under normalised contributions, $\mathbf{f}$ orders selections exactly as
#' $\mathbf{G}_{0.5}$, the VanRaden matrix centred at the fixed frequency $0.5$. The
#' two routes of this section, the allelic-similarity route and the fixed-base
#' route, land on the same matrix up to @eq-g05. They are not independent
#' evidence: the fixed-base route is one sentence of @meuwissen2020 citing
#' @toro2014, with the map derived in this chapter, and the papers share authors
#' (Woolliams is an author of both @gomezromano2016 and @meuwissen2020, Villanueva
#' and Fernández of both @gomezromano2016 and @toro2014). That is a consistency
#' between published treatments and this chapter's algebra; it is not a proof that
#' $\mathbf{f}$ is the right matrix to constrain.
#' 
#' **A limit of constraining this matrix.** The sources of this section state one.
#' @meuwissen2020 compare relationship matrices of three kinds,
#' homozygosity-based, drift-based and IBD-based, as the constraint of genomic
#' optimal contribution (GOC) selection in simulated populations selected over 20
#' generations, and classify the molecular kinship matrix as homozygosity-based.
#' They report, in their abstract, that managing inbreeding with a
#' homozygosity-based relationship "resulted in allele frequency changes toward 0.5
#' giving a low rate of increase in homozygosity for the panel used for management,
#' but not for unmanaged neutral loci, at the expense of a high genetic drift";
#' that with matrices "based on drift, following VanRaden and as in GCTA, drift was
#' low at the expense of a high rate of increase in homozygosity" (GCTA: the
#' genome-wide complex trait analysis software); and that
#' IBD-based matrices "limited both drift and the homozygosity-based rate of
#' inbreeding to their target values". In their
#' Methods they state that with $\mathbf{G}_{0.5}$ in optimal contributions "there
#' will be pressure to move allele-frequencies toward 0.5", with the covariance
#' between the allele-frequency change and the base frequency negative (their
#' Supplementary Information 1). Their setting is repeated generations of
#' selection under a target rate of inbreeding, not the single round of selection
#' among F1 hybrids of this book, so their magnitudes do not transfer here; what
#' this section takes from them is the direction of each trade.
#' @gomezromano2016 (p. 12) reach the same direction by intuition, not by a
#' measurement, for allelic-similarity matrices; in the next sentence they say that
#' optimisation with the cross-product matrices "will attempt to keep the gene
#' frequency unchanged", and that the choice between the two may depend on whether
#' a conservation programme puts first increasing genetic diversity or maintaining
#' the uniqueness of the population. Neither source makes one matrix better
#' without qualification: each pins a different lens. A constraint on $\theta_S$
#' computed from $\mathbf{f}$ fixes $m^{-1}\sum_k (p_{S,k}^2 + q_{S,k}^2)$, the
#' unweighted mean over the managed panel of the expected homozygosity, and with it
#' $GD_S = 1 - \theta_S$ of @eq-hp-gd, the same mean of the expected
#' heterozygosity. It does not fix $F_{hom}$, which weights each marker by
#' $1/(p_{0,k}q_{0,k})$; it does not pin $F_{drift}$, which is computed from the
#' allele frequencies against the frozen base; and it says nothing about loci
#' outside the panel (@sec-hp-inbreeding defines both metrics, @sec-hp-ibd states
#' the scope, @sec-genomic-era treats their gap). The consequence of these gaps
#' for this book's selections is measured in @sec-genomic-era, not here.
#' 
#' ## The division of labour
#' 
#' @tbl-matrix-roles sets the two matrices side by side.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-matrix-roles
#| tbl-cap: "The two matrices built from the same hybrid marker data and the job each has in this book. $\\mathbf{G}$: VanRaden genomic relationship (@eq-vanraden-g); $\\mathbf{f}$: molecular coancestry (@eq-f-molecular). $\\mathbf{G}$ cannot replace $\\mathbf{f}$ in a coancestry formula; the split of jobs is the book's convention."
#| echo: false
knitr::kable(
  data.frame(
    Matrix = c("$\\mathbf{G}$ (VanRaden)", "$\\mathbf{f}$ (molecular coancestry)"),
    Centring = c("sample allele frequencies", "none"),
    Range = c("no fixed bound, signed", "[0, 1]"),
    `Sum of all elements` = c("0 in exact arithmetic", "positive, informative"),
    Use = c("trait prediction (GBLUP); on a subset, a drift measure (@eq-g-subset-drift), not used for the budget",
            "coancestry-based diversity metrics"),
    check.names = FALSE
  )
)

#' 
#' This split is the convention throughout `hybdiv`: the coancestry-based diversity
#' metrics (`theta_group()` and those built on it, `gene_diversity()` and
#' `status_number()`) take `ctx[["f"]]`, and no function in `R/` reads
#' `ctx[["G"]]`; the chapters read it to predict traits (@sec-genomic-prediction)
#' and in diagnostics (@sec-ctx-built, @sec-era-step7). The frequency-based
#' metrics (among them `theta_from_freq()`, `he_nei()`, `gst()` and the `He`,
#' `alleles_lost`, `F_hom` and `F_drift` of `freq_metrics()`) are computed from
#' column means of `ctx[["X"]]` over `idx` (and, for `gst()`, over its
#' complement); `F_hom` and `F_drift` also read the frozen base frequencies
#' `ctx[["p0"]]`, and `alleles_lost` reads `ctx[["maf_pop"]]`, the minor allele
#' frequency of that base. They never read `ctx[["f"]]`, so a substitution of
#' $\mathbf{G}$ for $\mathbf{f}$ cannot reach them (@sec-hp-ibd).
#' `tests/testthat/test-metrics.R` asserts that every element of `ctx[["f"]]`
#' lies in $[0, 1]$, which fails if a centred matrix is stored in its place;
#' that $|\sum \mathbf{G}|$ stays below $N^2\epsilon\sum_{ij}|G_{ij}|$, with
#' $\epsilon$ the machine epsilon, the worst-case rounding of a sum of $N^2$ terms
#' (`r fmt_sci(tol_sum_G)` at this chapter's $N$, against the residue `sum_G` of
#' @tbl-g-sums), so a $\mathbf{G}$ whose centring frequencies are all shifted by
#' `r fmt_sci(delta_shift, 1)` already fails it (asserted in the chunk of @tbl-subset-sum-mc);
#' that @eq-g-subset-drift holds on random subsets; and that `theta_group()` over the whole population
#' returns the mean of $\mathbf{f}$, a value well away from the zero that
#' $\mathbf{G}$ would give, so a switch to $\mathbf{G}$ inside `theta_group()`,
#' and hence in the metrics built on it, fails the suite. Metrics that read
#' `ctx[["f"]]` directly, without going through `theta_group()`, are not covered by
#' that assertion.
#' 
#' @sec-subdivided takes $\mathbf{f}$ and asks what happens when the population it
#' describes is not one population, but several.
