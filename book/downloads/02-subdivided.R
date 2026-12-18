#' # Diversity in a subdivided population {#sec-subdivided}
#' 
# 02-subdivided -- standalone script of the chapter 02-subdivided.qmd
# Book: https://ederdbs.github.io/QG/02-subdivided.html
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

#' 
#' A breeding programme is never one population. It is heterotic groups, or
#' accessions, or landraces, or cycles -- and the diversity of the whole is not the
#' average of the diversity of the parts. @caballero2002 give the partition that
#' makes this precise, and this book uses it wherever it splits diversity within
#' and between pools (@tbl-keystone lists where): the diversity loss $\alpha$
#' (@sec-hp-cycle, @eq-catalogue-alpha), held under the budget $\alpha_{\max}$ in
#' @sec-ocs, is a loss of its total (@tbl-keystone), and the
#' within/between asymmetry that makes plant hybrid breeding different from animal
#' breeding is a statement about which of its terms that budget acts on and which
#' are only monitored (the second of the three departures of @sec-hp-not-animal).
#' 
#' This chapter follows @sec-coancestry. There the molecular coancestry
#' $\mathbf{f}$ is defined between single individuals; here the same quantity is
#' averaged over the individuals of subpopulations, and the partition of
#' @caballero2002 is stated in those terms. @sec-hp-popgen states the
#' partition for a set of hybrids, after @eq-hp-gd; the step from subpopulations of
#' individuals to hybrids partitioned over their parent lines is made in
#' @sec-keystone below.
#' 
#' The paper's central claim is uncomfortable and worth stating first: **a method
#' that ranks accessions by distance alone can invert the correct conclusion.** In
#' the paper's own imaginary example, an accession can be the most distant while
#' having so high an internal coancestry that removing it *raises* the diversity of
#' the metapopulation. @sec-ct-removal reproduces that result numerically.
#' 
#' ## Notation {#sec-ct-notation}
#' 
#' - A metapopulation of $n$ subpopulations; subpopulation $i$ has $N_i$
#'   individuals, $N_T = \sum_i N_i$. In this chapter $n$ and $N$ count
#'   subpopulations and individuals, not the selected and candidate hybrids
#'   of @sec-notation.
#' - A tilde, $\tilde{x}$, is a weighted mean **within** subpopulations:
#'   $\tilde{f} = \sum_i f_{ii} N_i / N_T$, $\tilde{F} = \sum_i F_i N_i / N_T$,
#'   $\tilde{s} = \sum_i s_i N_i / N_T$. On an allele frequency, $\tilde{p}_{k,i}$
#'   is the frequency of allele $k$ in subpopulation $i$ (the mean over its
#'   individuals).
#' - A bar, $\bar{x}$, is a mean over **all pairs** in the metapopulation,
#'   between-subpopulation pairs included:
#'   $\bar{f} = \sum_{i,j} f_{ij} N_i N_j / N_T^2$.
#' - Always $\bar{f} \le \tilde{f} \le \tilde{s}$. The differences between those
#'   three numbers *are* the partition of diversity. $\bar{D} = \sum_{i,j} D_{ij} N_i N_j / N_T^2$,
#'   the mean over all pairs of the Nei distance $D_{ij}$ of @eq-nei-distance
#'   [@caballero2002, Eq. 4], equals $\tilde f - \bar f$ and enters @eq-f-stats.
#' - Sums and means ($f_{ij}$, $s_i$, $\bar f$, $\tilde f$, $\tilde s$, the gene
#'   diversity ($GD$) terms) are computed per locus and then averaged over loci; never average
#'   frequencies first. The ratios ($\alpha_i$, $G_i$, $G$, $F_{IS}$, $F_{ST}$,
#'   $F_{IT}$) are formed **from those locus-averaged numerators and denominators**
#'   (a ratio of means), not averaged locus by locus; the identities of
#'   @eq-ratio-identities hold in that form and not for the mean of per-locus
#'   ratios.
#' - Quantities with the subscript $i$ or $ij$ ($f_{ii}$, $f_{ij}$, $s_i$, $F_i$)
#'   refer to **subpopulations**: $f_{ij}$ is the mean of the individual
#'   coancestry matrix of @sec-coancestry over the block of an individual of $i$
#'   with an individual of $j$, and $s_i$ the mean self-coancestry of the
#'   individuals of $i$. A single individual is the case $N_i = 1$, which is the
#'   meaning these symbols have in @sec-coancestry and @sec-hp-ibd. $\mathbf{f}$
#'   in bold is, in the worked example, the $n \times n$ matrix of subpopulations.
#' - $k$ indexes the alleles of one locus in the formulas below (they are written
#'   for a multiallelic locus; at a biallelic locus the sum has two terms). The
#'   first bullet of @sec-ct-oc uses $k$ for a biallelic locus instead,
#'   as @sec-coancestry does for a marker.
#' 
#' ::: {.callout-warning}
#' ## The subtle point, and the one most often got wrong
#' 
#' Every coancestry here includes the pairs of an individual with **itself** --
#' group coancestry in the sense of @cockerham1967. That is what makes $1 - f_{ii}$
#' exactly Nei's gene diversity $1 - \sum_k \tilde p_{k,i}^2$ [@nei1973] -- the
#' plug-in form, without the small-sample correction $2N_i/(2N_i - 1)$ (the factor
#' that removes the bias derived under @eq-alpha-g) -- and it is
#' what makes the algebra close. The identity $1 - f_{ii} = H_e$ for a set is
#' @eq-hp-gd, derived in @sec-identity.
#' Drop the diagonal and none of the identities of this chapter hold.
#' 
#' The plug-in form fixes what every quantity of this chapter describes. Computed
#' on the genotyped individuals, $f_{ii}$, $\tilde f$, $\bar f$, $\bar D$,
#' $F_{ST}$, the $GD$ terms, the removal analysis of @sec-ct-removal and the
#' optimal contributions of @sec-ct-oc are exact descriptions of **those
#' individuals**. Read as estimates for the accession or population they were
#' sampled from, they are biased: under random mating within the accession the
#' plug-in $f_{ii}$ exceeds $\sum_k p_k^2$ by $(1 - \sum_k p_k^2)/(2N_i)$ in
#' expectation (derived under @eq-alpha-g), most for the smallest $N_i$, and every
#' quantity built on it inherits the excess. @caballero2002 [pp. 291-292] state
#' that corrections for finite sample size are needed when the individuals are a
#' sample. This chapter corrects only the reading of $\alpha_i$ and $G_i$
#' (@eq-alpha-baseline); what the correction does to the worked example is shown
#' in @sec-ct-removal and @sec-ct-oc.
#' :::
#' 
#' ## The three coancestry blocks
#' 
#' ### $f_{ij}$, between subpopulations {#sec-ct-fij}
#' 
#' The probability that two alleles, one sampled at random in subpopulation $i$ and
#' one in $j$, are identical. From markers, $f_{ij} = \sum_k \tilde p_{k,i}
#' \tilde p_{k,j}$.
#' 
#' Read it as **redundancy** between two materials. If you cross plants of $i$ with
#' plants of $j$, the progeny has expected molecular inbreeding $F = f_{ij}$, the
#' probability that its two alleles at a marker are identical in state (the
#' molecular $F$ of @sec-hp-inbreeding, not an inbreeding coefficient against a
#' pedigree base). That is all it answers about recombining the two accessions:
#' how homozygous at the markers the progeny is expected to be. What the cross is
#' worth needs merit and dominance, which a coancestry does not carry.
#' 
#' On this molecular scale no fixed level of $f_{ij}$ marks two materials as
#' redundant. $f_{ij}$ is identity in state, and it equals the pedigree coancestry
#' only if there is an infinite number of loci in the base population with all the
#' alleles at each locus different [@caballero2002, p. 292], which a biallelic panel
#' cannot satisfy: for unrelated lines the
#' expected $f_{ij}$ is the base-population floor
#' $m^{-1}\sum_k (p_{b,k}^2 + q_{b,k}^2) \ge 1/2$, with $p_{b,k}$ the base-population
#' frequency at marker $k$ of the panel, and the observed level of a
#' set is the panel floor of its own frequencies, which moves with the markers
#' retained (@sec-f-molecular, @tbl-panel-floor). The book's simulated pools
#' (`book_cfg`, @sec-coancestry) show a level well above zero for lines of
#' different pools:
#' 
## -----------------------------------------------------------------------------
#| label: fl-ranges
ctx <- simulate_data(book_cfg)
fL  <- ctx[["fL"]]
inA <- ctx[["pool"]] == "A"
fAB <- fL[inA, !inA]
fWI <- c(fL[inA, inA][upper.tri(fL[inA, inA])],
         fL[!inA, !inA][upper.tri(fL[!inA, !inA])])
fl_rng <- c(between_min = min(fAB), between_max = max(fAB),
            between_mean = mean(fAB), within_min = min(fWI),
            within_max = max(fWI), within_mean = mean(fWI))

#' 
#' The coancestry between two inbred lines from *opposite* heterotic pools ranges
#' from `r fmt(fl_rng[["between_min"]], 3)` to `r fmt(fl_rng[["between_max"]], 3)`
#' (mean `r fmt(fl_rng[["between_mean"]], 3)`), and between two lines of the
#' *same* pool from `r fmt(fl_rng[["within_min"]], 3)` to
#' `r fmt(fl_rng[["within_max"]], 3)` (mean `r fmt(fl_rng[["within_mean"]], 3)`).
#' What separates complementary from redundant material is therefore the contrast
#' between the two distributions, measured on one panel, and not a threshold
#' carried over from another panel. The ranges above come from one simulated
#' draw at the teaching scale and are not a property of maize pools.
#' 
#' ### $f_{ii}$, within a subpopulation
#' 
#' The case $i = j$. From markers $f_{ii} = \sum_k \tilde p_{k,i}^2$, the expected
#' homozygosity, so
#' 
#' $$1 - f_{ii} \;=\; H_{e,i} \;=\; \text{Nei's gene diversity of accession } i.$$ {#eq-fii-he}
#' 
#' A landrace accession regenerated repeatedly from few plants accumulates
#' coancestry, and its $f_{ii}$ rises with no visible symptom. That makes $f_{ii}$
#' an alarm for genetic erosion *inside* a genebank (read against the sampling
#' excess of the callout of @sec-ct-notation when the accession is sampled). A distance tree
#' misreads it: $D_{ij}$ contains $f_{ii}/2$ (@eq-nei-distance), so a rising
#' $f_{ii}$ makes the accession look *more* distinct from the others.
#' 
#' ### $s_i$ and $F_i$, self-coancestry and molecular inbreeding
#' 
#' $$s_i = \sum_k \sum_l \frac{p_{k,l,i}^2}{N_i}, \qquad
#'   F_i = 2 s_i - 1, \qquad 2(1 - s_i) = 1 - F_i = H_{o,i}$$ {#eq-self-coancestry}
#' 
#' with $p_{k,l,i}$ the frequency of allele $k$ *within* individual $l$ of
#' subpopulation $i$: 0, 0.5 or 1 for a diploid, that is, the 0/1/2 dosage divided
#' by 2 (`ct_partition()` does exactly this). For a biallelic marker and the
#' reference allele, $p_{k,l,i}$ is the within-individual frequency that
#' @sec-notation writes $x$; there $x_{ik}$ indexes an individual and a marker,
#' here $k$ indexes an allele. On the 0/1/2 scale itself $s_i$
#' would leave $[0.5, 1]$ and $F_i$ would leave $[0, 1]$. $H_{o,i}$ is the
#' observed heterozygosity, the mean over individuals of the fraction of loci at
#' which the individual is heterozygous. A heterozygote has self-coancestry 0.5 at
#' the locus, so $1 - s_i$ is *half* the observed heterozygosity, not all of it.
#' 
#' ::: {.callout-warning}
#' ## $F_i$ here is molecular, and is not $F_{IS}$
#' 
#' By @eq-self-coancestry $F_i = 1 - H_{o,i}$ is the observed fraction of
#' homozygous loci of the individuals of $i$, a function of their genotypes alone;
#' it is not measured against a base. It is therefore not an inbreeding coefficient
#' relative to a pedigree base, which would need the base to have all its alleles
#' different (@sec-ct-fij), and its level depends on the allele frequencies of the
#' marker panel (the $H_o$ of an outbred individual does), so it is **not**
#' comparable across studies using different marker panels. For the question "is
#' this population mating at random?", use $\alpha_i$ of @eq-alpha-g, read against
#' its baseline (@eq-alpha-baseline).
#' :::
#' 
#' In soybean, rice and wheat, pure lines have $s_i \to 1$, so $F_i \to 1$ and
#' $H_o \to 0$. That is expected, not a symptom. It changes only *where* the
#' diversity resides.
#' 
#' ## Two per-subpopulation metrics
#' 
#' $$\alpha_i = \frac{F_i - f_{ii}}{1 - f_{ii}}, \qquad
#'   G_i = \frac{s_i - f_{ii}}{1 - f_{ii}} = \frac{1 + \alpha_i}{2}$$ {#eq-alpha-g}
#' 
#' $\alpha_i$ is the subpopulation's analogue of $F_{IS}$, not the diversity
#' loss $\alpha$ of @sec-hp-cycle, and $G_i$ is not a genomic relationship
#' matrix $\mathbf{G}$. A positive $\alpha_i$ means an excess
#' of homozygotes (selfing, mating among relatives, a Wahlund effect from internal
#' substructure, null alleles); negative means an excess of heterozygotes
#' (dioecy, self-incompatibility, selection, or a freshly formed F1 or synthetic) --
#' but both are read against the baseline of the plug-in form, which is not zero.
#' 
#' **The baseline under random mating.** Take $N_i$ diploid individuals whose
#' genotypes are drawn independently at Hardy-Weinberg proportions from a
#' population with allele frequencies $p_k$ at a locus, and let $\tilde p_k$ be the
#' sample frequency, over the $2N_i$ alleles. Then $\mathbb{E}[F_i] = \sum_k p_k^2$
#' (the Hardy-Weinberg homozygosity) and
#' $\mathbb{E}[f_{ii}] = \mathbb{E}\sum_k \tilde p_k^2 = \sum_k p_k^2 +
#' (1 - \sum_k p_k^2)/(2N_i)$, because $\mathrm{Var}(\tilde p_k) = p_k(1 - p_k)/(2N_i)$.
#' So $\mathbb{E}[F_i - f_{ii}] = -(1 - \sum_k p_k^2)/(2N_i)$,
#' $\mathbb{E}[1 - f_{ii}] = (1 - \sum_k p_k^2)(2N_i - 1)/(2N_i)$, and the ratio
#' of these locus-averaged expectations (the form in which the chapter computes
#' $\alpha_i$, @sec-ct-notation) is
#' $$\mathbb{E}[F_i - f_{ii}] \,/\, \mathbb{E}[1 - f_{ii}] \;=\; -\frac{1}{2N_i - 1},
#' \qquad\text{so}\quad G_i = \frac{1 + \alpha_i}{2} \;\to\; \frac{N_i - 1}{2N_i - 1} < \tfrac12 .$$ {#eq-alpha-baseline}
#' This is exact for the ratio of expectations and a first-order statement for
#' the expectation of the ratio. Under exact random mating a negative $\alpha_i$
#' and a $G_i$ below $1/2$ are therefore the null for a small accession, not
#' evidence of an excess of heterozygotes: $\alpha_i = -1/7$ for $N_i = 4$ plants
#' and $-1/23$ for $N_i = 12$, vanishing only as $N_i$ grows. Multiplying
#' $1 - f_{ii}$ by $2N_i/(2N_i - 1)$ makes its expectation $1 - \sum_k p_k^2$ (from
#' the expectation above) and removes this bias.
#' Only the departure of $\alpha_i$ from $-1/(2N_i - 1)$ is read in the mating
#' column of @tbl-mating-meter. How large a departure must be to count depends on
#' the spread of $\alpha_i$ between samples, which the simulation of `alpha-baseline-check` reports for
#' one number of loci; no test is proposed here. Two limits of the derivation: it assumes
#' independent sampling of individuals from a Hardy-Weinberg population (no
#' subdivision inside the sample, no linkage effect on the expectation). It is
#' algebra, so the chunk `alpha-baseline-check` checks it twice: by exact enumeration of the
#' Hardy-Weinberg samples, and by simulating random-mating samples and passing
#' them through `ct_partition()`.
#' 
## -----------------------------------------------------------------------------
#| label: alpha-baseline-check
# (1) Exact. One biallelic locus, N diploids at Hardy-Weinberg: enumerate every
#     genotype count (n0, n1, n2) with its multinomial probability. Per count,
#     F = homozygous fraction and f_ii = pt^2 + (1 - pt)^2, pt = (n1 + 2 n2)/(2N).
enum_alpha <- function(N, p) {
  n <- as.matrix(expand.grid(n0 = 0:N, n1 = 0:N))
  n <- cbind(n, n2 = N - rowSums(n))
  n <- n[n[, "n2"] >= 0, , drop = FALSE]
  pr <- exp(lfactorial(N) - rowSums(lfactorial(n)) +
            drop(n %*% log(c((1 - p)^2, 2 * p * (1 - p), p^2))))
  pt <- (n[, "n1"] + 2 * n[, "n2"]) / (2 * N)
  c(total = sum(pr), EF = sum(pr * (n[, "n0"] + n[, "n2"]) / N),
    Ef = sum(pr * (pt^2 + (1 - pt)^2)))
}
N_chk  <- c(4, 12, 50)
p_grid <- c(0.05, 0.2, 0.5, 0.7, 0.95)
enum_dev <- vapply(N_chk, function(N) {
  e <- vapply(p_grid, function(p) enum_alpha(N, p), numeric(3))
  stopifnot(all.equal(e["total", ], rep(1, length(p_grid)), tolerance = 1e-12))
  a_loc <- (e["EF", ] - e["Ef", ]) / (1 - e["Ef", ])         # every locus
  a_avg <- mean(e["EF", ] - e["Ef", ]) / mean(1 - e["Ef", ]) # ratio of locus means
  c(max(abs(a_loc + 1 / (2 * N - 1))), abs(a_avg + 1 / (2 * N - 1)),
    abs((1 + a_avg) / 2 - (N - 1) / (2 * N - 1)))
}, numeric(3))
stopifnot(all(enum_dev < 1e-12))

# (2) Simulation: 60 random-mating samples of N = 4, 12, 50 plants at 3000 loci
#     through ct_partition(); mean over samples against the baseline, with the
#     Monte Carlo s.e. (samples are independent). Tolerance: 4 s.e.
m_sim <- 3000; R_sim <- 60
pop_sim <- rep(sprintf("N%02d", N_chk), N_chk)
set.seed(5)
p_sim <- stats::runif(m_sim, 0.05, 0.95)
sim <- vapply(seq_len(R_sim), function(r) {
  g <- do.call(rbind, lapply(N_chk, function(N)
         matrix(stats::rbinom(N * m_sim, 2, rep(p_sim, each = N)), N)))
  bs <- ct_partition(g, pop_sim)[["by_subpop"]]
  c(bs[["alpha_i"]], bs[["G_i"]])
}, numeric(6))
sim_mean <- rowMeans(sim); sim_se <- apply(sim, 1, stats::sd) / sqrt(R_sim)
sim_th   <- c(-1 / (2 * N_chk - 1), (N_chk - 1) / (2 * N_chk - 1))
sim_z    <- (sim_mean - sim_th) / sim_se
stopifnot(all(abs(sim_z) < 4))
f3 <- function(x) sprintf("%.3f", x)   # prose: fixed decimals (fmt() drops trailing 0s)
f4 <- function(x) sprintf("%.4f", x)

#' 
#' The enumeration reproduces $-1/(2N_i - 1)$ and $(N_i - 1)/(2N_i - 1)$ to
#' `r fmt_sci(max(enum_dev), 1)` (machine precision), at every locus and for the locus-averaged
#' ratio. The simulation gives a mean $\alpha_i$ of
#' `r f3(sim_mean[1])`, `r f3(sim_mean[2])` and `r f3(sim_mean[3])` for
#' $N_i = `r paste(N_chk, collapse = ", ")`$ (baseline `r f3(sim_th[1])`, `r f3(sim_th[2])`,
#' `r f3(sim_th[3])`; largest deviation `r sprintf("%.1f", max(abs(sim_z)))` Monte Carlo
#' standard errors) and a mean $G_i$ of `r f3(sim_mean[4])`,
#' `r f3(sim_mean[5])`, `r f3(sim_mean[6])`, which is the baseline
#' $(N_i - 1)/(2N_i - 1)$ and not $0.5$. The standard deviation of $\alpha_i$
#' between samples is `r f3(sim_se[1] * sqrt(R_sim))`,
#' `r f3(sim_se[2] * sqrt(R_sim))` and `r f3(sim_se[3] * sqrt(R_sim))` for
#' the same three sizes; it is the scale against which a departure from the
#' baseline is judged, and it holds for `r m_sim` independent loci only.
#' 
#' $G_i$ is the proportion of the accession's diversity that sits **between**
#' individuals rather than inside them. It is a mating-system meter (@tbl-mating-meter):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-mating-meter
#| tbl-cap: "$G_i$ (@eq-alpha-g), the share of an accession's gene diversity that lies between individuals rather than within them, read as a mating-system meter: its value under each mating situation and the material in which that situation is typical. $G_i$ tends to 0.5 under random mating only as $N_i$ grows (@eq-alpha-baseline); $N_i$ is the number of plants sampled."
#| echo: false
knitr::kable(data.frame(
  `G_i` = c("$\\approx (N_i - 1)/(2N_i - 1)$, below 0.5", "below that baseline",
            "between that baseline and 1", "1"),
  Situation = c("random mating (plug-in baseline)", "excess of heterozygotes",
                "excess of homozygotes: partial selfing, mating among relatives, Wahlund effect",
                "all individuals homozygous at every locus, the accession not fixed"),
  `Typical material` = c("maize, sunflower, open populations",
                         "F1 synthetics, heterozygous clones, self-incompatibles",
                         "mixed-mating species, accessions with internal structure",
                         "inbred lines, doubled haploids, selfing species"),
  check.names = FALSE),
  col.names = c("$G_i$", "Situation", "Typical material"))

#' 
#' Operationally, $1 - G_i$ is the fraction of the diversity of the sample stored
#' *inside* each plant. This is a qualitative guide to the sampling design, not a
#' sample-size calculation (none is made here). With $G_i \to 1$ (selfers), the
#' diversity lies between plants, one plant carries almost none of it and many
#' plants per accession are needed. With $G_i$ near its random-mating baseline
#' (maize), about half of the sample's diversity lies inside each plant, so fewer
#' plants are needed.
#' 
#' ## Distances, and what they actually are
#' 
#' Nei's minimum distance between subpopulations [@caballero2002, Eq. 3 and
#' p. 291; named in @toro2005, §3a] is
#' 
#' $$D_{ij} = \frac{f_{ii} + f_{jj}}{2} - f_{ij}
#'                   = \sum_k \tfrac{1}{2}(\tilde p_{k,i} - \tilde p_{k,j})^2 .$$ {#eq-nei-distance}
#' 
#' Note what that is: **half the sum of squared allele-frequency differences** -- a
#' variance component, not an evolutionary distance calibrated in time. It is the
#' piece that enters $F_{ST}$, and it is legitimate. The error in a
#' distance-only method is not using $D_{ij}$; it is using *only*
#' $D_{ij}$.
#' 
#' ::: {.callout-tip}
#' ## No double sum over individuals is needed
#' 
#' Between individuals $l$ and $l'$ the distance is
#' $d_{ll'} = (s_l + s_{l'})/2 - f_{ll'}$, with $s_l$ and $f_{ll'}$ the
#' self-coancestry and coancestry of single individuals (@eq-self-coancestry with
#' $N_i = 1$); at a biallelic locus it equals $(p_l - p_{l'})^2$, $p_l$ the
#' within-individual frequency, and over loci it is averaged. The mean of
#' $d_{ll'}$ over all pairs of an individual of $i$ and an individual of $j$,
#' $\bar d_{ij}$, computed literally as a double sum over all pairs of
#' individuals, costs $O(N_i N_j m)$. The identity
#' $\bar d_{ij} = (s_i + s_j)/2 - f_{ij}$ is exact and needs only the
#' subpopulation frequencies and self-coancestries, at cost $O(N_T m + n^2 m)$.
#' $\bar d_{ij}$ is not the $D_{ij}$ of @eq-nei-distance: its diagonal $\bar d_{ii} = s_i - f_{ii}$
#' is not zero, and Nei's distance is recovered as
#' $D_{ij} = \bar d_{ij} - (\bar d_{ii} + \bar d_{jj})/2$. Both
#' identities are those of @caballero2002 [p. 290 and Eq. 3], where $\bar d_{ij}$
#' is their distance between individuals; they follow by substituting the
#' definitions of $d_{ll'}$, $s_i$ (@eq-self-coancestry) and $f_{ij}$. The cost
#' comparison is this chapter's; no
#' timing at genebank scale was run for it.
#' :::
#' 
#' ## Each accession's share of $\bar f$, and what it is not
#' 
#' $$\bar{f} = \sum_{i} \frac{N_i}{N_T}
#'   \Big[\, \underbrace{f_{ii}}_{\text{internal coancestry}}
#'         - \underbrace{\textstyle\sum_j D_{ij} N_j / N_T}_{\text{mean distance to the others}} \Big]$$ {#eq-fbar-decomp}
#' 
#' @eq-fbar-decomp is an additive allocation of $\bar f$ among the
#' subpopulations [@caballero2002, Eq. 5]: the $N_i/N_T$-weighted brackets sum to
#' $\bar f$, and the paper prints them as each subpopulation's proportional
#' contribution to global coancestry [Table 2b, last column]. The bracket has a
#' term that rises with the internal coancestry $f_{ii}$ and a term that falls with
#' the mean distance to the others, but the two are not separable: $D_{ij}$
#' contains $f_{ii}/2$ (@eq-nei-distance), so the bracket equals
#' $f_{ii}/2 - \tilde f/2 + f_{i\cdot}$, with $f_{i\cdot} = \sum_j f_{ij} N_j/N_T$
#' the mean coancestry of $i$ with the metapopulation, and a rise of $f_{ii}$
#' raises the "distance" term as well.
#' 
#' The allocation is not the effect of removing a subpopulation. Write $w_i$ for
#' the weights in use (census, $N_i/N_T$, or equal, $1/n$) and $f_{i\cdot}$ with
#' those weights. Removing $i$ and rescaling the remaining weights to sum to one
#' gives $\bar f_{-i} = (\bar f - 2 w_i f_{i\cdot} + w_i^2 f_{ii})/(1 - w_i)^2$,
#' so removal lowers $\bar f$, and so raises $GD_T = 1 - \bar f$, exactly when
#' 
#' $$2 f_{i\cdot} - w_i f_{ii} \;>\; \bar f\,(2 - w_i),$$ {#eq-removal-criterion}
#' 
#' which is neither term of @eq-fbar-decomp. @sec-ct-removal applies both to the
#' worked example of the paper, where all four weighted brackets are positive and
#' the largest belongs to the subpopulation whose removal costs the most.
#' 
#' ## F statistics and the partition {#sec-ct-fstats}
#' 
#' $$F_{IS} = \frac{\tilde F - \tilde f}{1 - \tilde f}, \qquad
#'   F_{ST} = \frac{\tilde f - \bar f}{1 - \bar f} = \frac{\bar D}{1 - \bar f}, \qquad
#'   F_{IT} = \frac{\tilde F - \bar f}{1 - \bar f}$$ {#eq-f-stats}
#' 
#' with $(1 - F_{IT}) = (1 - F_{IS})(1 - F_{ST})$. $\tilde F$ is the $N_i$-weighted
#' mean of the $F_i$ of @eq-self-coancestry; the subscripts follow the usual
#' reading, I for individual, S for subpopulation, T for the whole
#' metapopulation. Eq. 6 of @caballero2002 writes these formulas, which they call
#' Wright's [-@wright1969] F-statistics (*Evolution and the Genetics of
#' Populations*, vol. 2, as cited there); @toro2005 [§3a] credit the form
#' $F_{ST} = \bar D/(1 - \bar f)$ to @cockerham1969. Those are the attributions
#' this chapter reports; the original papers were not read for it.
#' 
#' **What this $F_{ST}$ is, in heterozygosity terms.** With the plug-in form of
#' @sec-ct-notation, $1 - \bar f = H_T$ ($= GD_T$, @eq-gd-partition below) is the gene diversity of the pooled sample's
#' frequencies $\bar p_k$, $1 - \tilde f = H_S$ ($= GD_{WS}$) is the $N_i$-weighted mean of the
#' $H_{e,i}$ of @eq-fii-he, and $\tilde F = 1 - \tilde H_o$ with $\tilde H_o$ the $N_i$-weighted
#' mean of the observed heterozygosities $H_{o,i}$. Hence
#' $$F_{ST} = \frac{H_T - H_S}{H_T}, \qquad F_{IS} = 1 - \frac{\tilde H_o}{H_S},
#'   \qquad F_{IT} = 1 - \frac{\tilde H_o}{H_T},$$ {#eq-f-stats-het}
#' each $H$ averaged over loci first, so that $F_{ST}$ is a ratio of locus-averaged
#' numerator and denominator (@sec-ct-notation). It is also $GD_{BS}/GD_T$
#' (@eq-ratio-identities).
#' 
## -----------------------------------------------------------------------------
#| label: fst-two-forms
# The same n_h random hybrids as `tbl-keystone-check` (same seed, same draw).
n_h <- 30; seed_h <- 7
set.seed(seed_h)
idx_f <- sample(ctx[["N"]], n_h)
tp    <- theta_pools(idx_f, ctx)
ft    <- (tp[["theta_A"]] + tp[["theta_B"]]) / 2                 # f-tilde
fb    <- (tp[["theta_A"]] + 2 * tp[["theta_AB"]] + tp[["theta_B"]]) / 4  # f-bar
fst_this    <- (ft - fb) / (1 - fb)                              # @eq-f-stats
fst_between <- (ft - tp[["theta_AB"]]) / (1 - tp[["theta_AB"]])  # between-referenced
stopifnot(all.equal(gd_partition(idx_f, ctx, tp)[["F_ST"]], fst_this, tolerance = 1e-12))
fst_cmp <- c(this = fst_this, between = fst_between, ratio = fst_between / fst_this)
# equal pool weights: f-bar = (f-tilde + theta_AB)/2, so the ratio is 2 - F^btw exactly
stopifnot(all.equal(fst_cmp[["ratio"]], 2 - fst_cmp[["between"]], tolerance = 1e-12))

# One biallelic locus, two populations of equal weight, from the coancestries:
# the closed forms of the prose, over 200 random (p_A, p_B), and the worked case.
one_locus <- function(pA, pB) {
  f1  <- function(p) p^2 + (1 - p)^2                    # f_ii at a biallelic locus
  fAB <- pA * pB + (1 - pA) * (1 - pB)
  tw  <- (f1(pA) + f1(pB)) / 2
  fb1 <- (f1(pA) + f1(pB) + 2 * fAB) / 4
  pb  <- (pA + pB) / 2; dp <- pA - pB
  this <- (tw - fb1) / (1 - fb1); btw <- (tw - fAB) / (1 - fAB)
  stopifnot(all.equal(this, dp^2 / (4 * pb * (1 - pb)), tolerance = 1e-12),
            all.equal(btw, dp^2 / (2 * pb * (1 - pb) + dp^2 / 2), tolerance = 1e-12),
            all.equal(btw / this, 4 * pb * (1 - pb) / (2 * pb * (1 - pb) + dp^2 / 2),
                      tolerance = 1e-12),
            all(btw / this >= 1 - 1e-12), all(btw / this <= 2))
  rbind(this = this, between = btw)
}
set.seed(11)
invisible(one_locus(stats::runif(200), stats::runif(200)))
stopifnot(all.equal(unname(one_locus(0.2, 0.6)[, 1]), c(1 / 6, 2 / 7), tolerance = 1e-12))

#' 
#' **It is not the only statistic written $F_{ST}$.** A statistic referenced to the
#' coancestry *between* populations, $F^{\text{btw}}_{ST} = (\theta_w - \theta_{AB})/(1 - \theta_{AB})$ with
#' $\theta_w$ the mean coancestry within populations and $\theta_{AB}$ between
#' populations, is also written $F_{ST}$; @sec-hp-inbreeding records that the book
#' computes both, that @sec-stages names the second $F^{\text{btw}}_{ST}$, and that they differ. This chapter cites no external source for
#' that usage and does not use the statistic. The two take different values on the
#' same data. At one biallelic locus with allele frequency $p_A$ in one population and
#' $p_B$ in the other, equal weights, $\bar p = (p_A + p_B)/2$ and
#' $y = p_A - p_B$ (the $y_k$ of @sec-notation at locus $k$), the statistic of @eq-f-stats is
#' $y^2 / (4\bar p \bar q)$ and $F^{\text{btw}}_{ST}$ is
#' $y^2 / (2\bar p \bar q + y^2/2)$; their ratio,
#' $4\bar p \bar q / (2\bar p \bar q + y^2/2)$, is $2 - F^{\text{btw}}_{ST}$, so it lies in $[1, 2]$ and tends to
#' 2 as $y \to 0$. For $p_A = 0.2$, $p_B = 0.6$ the two are $1/6$ and $2/7$.
#' The same relation, $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST}$, holds
#' exactly for locus-averaged coancestries whenever the two populations have equal
#' weights (@sec-hp-inbreeding, @eq-stages-fst-ratio), which every set of A $\times$ B hybrids has. On the
#' `r n_h` random hybrids of the book's simulated pools used in
#' @sec-keystone, $F^{\text{btw}}_{ST}$ is
#' `r f3(fst_cmp[["between"]])` against `r f3(fst_cmp[["this"]])` for the
#' statistic of @eq-f-stats (one draw, seed `r seed_h`); their ratio, `r sprintf("%.2f", fst_cmp[["ratio"]])`,
#' is not a second draw-specific result but $2 - F^{\text{btw}}_{ST}$. A value
#' of $F_{ST}$ must therefore be read with its reference stated; in this chapter it
#' is always @eq-f-stats.
#' 
#' The partition itself, of gene diversity ($GD$) into the terms named in
#' @tbl-gd-partition, is the heart of @caballero2002:
#' 
#' $$(1 - \bar f) = \underbrace{(1 - \tilde s)}_{GD_{WI}}
#'               + \underbrace{(\tilde s - \tilde f)}_{GD_{BI}}
#'               + \underbrace{(\tilde f - \bar f)}_{GD_{BS}}$$ {#eq-gd-partition}
#' 
## -----------------------------------------------------------------------------
#| label: tbl-gd-partition
#| tbl-cap: "The partition of gene diversity of @caballero2002 (@eq-gd-partition): each component, its definition in coancestries and its biological reading. $\\bar f$: mean coancestry over all pairs; $\\tilde f$, $\\tilde s$: within-subpopulation weighted means of coancestry and self-coancestry; $H_e$: expected heterozygosity; $\\tilde H_o$: $N_i$-weighted mean observed heterozygosity; $\\bar D$: mean Nei distance over all pairs."
#| echo: false
knitr::kable(data.frame(
  Component = c("$GD_T = 1 - \\bar f$", "$GD_{WI} = 1 - \\tilde s$",
                "$GD_{BI} = \\tilde s - \\tilde f$", "$GD_{WS} = 1 - \\tilde f$",
                "$GD_{BS} = \\tilde f - \\bar f$"),
  Definition = c("total diversity", "within individuals",
                 "between individuals, within accession",
                 "within subpopulations", "between subpopulations"),
  Biologically = c("$H_e$ of the whole metapopulation if all subpopulations were merged",
                   "half the observed heterozygosity inside each plant, $\\tilde H_o/2$",
                   "segregating variation available to within-population selection",
                   "$GD_{WI} + GD_{BI}$",
                   "divergence, $\\bar D$; the component built from distances alone"),
  check.names = FALSE),
  col.names = c("Component, defined in coancestries", "Name", "Biological reading"))

#' 
#' The four components satisfy the identities
#' 
#' $$\frac{GD_{WI}}{GD_T} = (1-G)(1-F_{ST}), \quad
#'   \frac{GD_{BI}}{GD_T} = G(1-F_{ST}), \quad
#'   \frac{GD_{WS}}{GD_T} = 1-F_{ST}, \quad
#'   \frac{GD_{BS}}{GD_T} = F_{ST},$$ {#eq-ratio-identities}
#' 
#' where $G = (\tilde s - \tilde f)/(1 - \tilde f)$ is the metapopulation
#' analogue of $G_i$ (@eq-alpha-g). Since $s_i - f_{ii} = G_i (1 - f_{ii})$,
#' $G = \sum_i N_i (1 - f_{ii}) G_i / \sum_i N_i (1 - f_{ii})$: a mean of the
#' $G_i$ weighted by $N_i (1 - f_{ii})$, not the census mean
#' $\sum_i (N_i/N_T)\, G_i$. The two coincide when all $G_i$ are equal or all
#' $f_{ii}$ are equal, and the first two identities then hold with either; when
#' both the $G_i$ and the $f_{ii}$ differ the two means generally differ, and the
#' first two identities fail with the census mean (the chunk of @tbl-toy-partition exhibits one
#' such case). They follow from $1 - F_{ST} = (1 - \tilde f)/(1 - \bar f)$.
#' 
## -----------------------------------------------------------------------------
#| label: toy-design
m_toy <- 400; N_toy <- c(10, 6, 8); seed_toy <- 1   # the toy metapopulation below

#' 
#' Every identity of this chapter so far needs individual genotypes, so the chunk
#' below draws a toy metapopulation -- two random-mating subpopulations and one of
#' inbred lines, `r m_toy` biallelic loci -- runs `ct_partition()` on it, and asserts
#' each identity, the distance identities against a literal double sum over pairs
#' of individuals and against the frequency form of @eq-nei-distance; the
#' resulting partition is printed in @tbl-toy-partition:
#' 
## -----------------------------------------------------------------------------
#| include: false
cap_toy <- sprintf("Toy metapopulation of the chunk (two random-mating subpopulations of %d and %d plants and one of %d inbred lines, %d biallelic loci, one draw, seed %d): the metapopulation $G$ of @eq-ratio-identities, weighted by $N_i(1 - f_{ii})$, and the census mean $\\sum_i (N_i/N_T)\\\\,G_i$, which does not satisfy the identities; and the components of the gene-diversity partition (@eq-gd-partition, @tbl-gd-partition). Dimensionless.",
                   N_toy[1], N_toy[2], N_toy[3], m_toy, seed_toy)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-toy-partition
#| tbl-cap: !expr cap_toy
tol   <- 1e-12                                        # exact identities: machine precision
pop   <- rep(c("a_out", "b_out", "c_inbred"), N_toy)
set.seed(seed_toy)
p_toy <- matrix(stats::runif(3 * m_toy), 3)          # subpopulation frequencies
geno  <- rbind(                                       # 0/1/2 dosage
  matrix(stats::rbinom(N_toy[1] * m_toy, 2, rep(p_toy[1, ], each = N_toy[1])), N_toy[1]),
  matrix(stats::rbinom(N_toy[2] * m_toy, 2, rep(p_toy[2, ], each = N_toy[2])), N_toy[2]),
  matrix(2 * stats::rbinom(N_toy[3] * m_toy, 1, rep(p_toy[3, ], each = N_toy[3])), N_toy[3]))

ct  <- ct_partition(geno, pop)
gl  <- ct[["global"]]; GD <- ct[["diversity"]]; bs <- ct[["by_subpop"]]
s_i <- bs[["s_i"]]; f_ct <- unname(ct[["f"]])

# 2(1 - s_i) = 1 - F_i = H_o, with H_o counted from the genotypes
H_o <- as.vector(tapply(rowMeans(geno == 1), factor(pop), mean))
stopifnot(all.equal(2 * (1 - s_i), H_o, tolerance = tol),
          all.equal(1 - bs[["F_i"]], H_o, tolerance = tol),
          identical(s_i[3], 1))                       # inbred lines: 1 - s_i = 0
stopifnot(mean(geno^2 + (1 - geno)^2) > 1)            # 0/1/2 used as p: s leaves [0.5, 1]
stopifnot(all.equal(bs[["G_i"]], (1 + bs[["alpha_i"]]) / 2, tolerance = tol))

# f_bar <= f_til <= s_til, and f_bar = sum_i w_i [f_ii - sum_j D_ij w_j]
stopifnot(gl[["f_bar"]] <= gl[["f_til"]], gl[["f_til"]] <= gl[["s_til"]],
          all.equal(sum(bs[["contrib_fbar"]]), gl[["f_bar"]], tolerance = tol))

# census weights: f_bar is the mean of the individual coancestry matrix over all
# pairs, diagonal included (the group coancestry of the whole set)
stopifnot(all.equal(mean(molecular_coancestry(geno / 2)), gl[["f_bar"]], tolerance = tol))

# F statistics
stopifnot(all.equal(gl[["F_ST"]], (gl[["f_til"]] - gl[["f_bar"]]) / (1 - gl[["f_bar"]]),
                    tolerance = tol),
          all.equal(1 - gl[["F_IT"]], (1 - gl[["F_IS"]]) * (1 - gl[["F_ST"]]), tolerance = tol))

# @eq-f-stats-het: the same statistics from heterozygosities. Pooled frequencies
# (census weights) give H_T; H_S is the N_i-weighted mean of 2 p_i q_i; H_o is
# counted from the genotypes. Everything averaged over loci first.
p_i   <- t(vapply(split(seq_len(nrow(geno)), factor(pop)),
                  function(ix) colMeans(geno[ix, , drop = FALSE]) / 2, numeric(m_toy)))
p_all <- colMeans(geno) / 2
H_T_l <- 2 * p_all * (1 - p_all)                      # per locus
H_S_l <- colSums(ct[["w"]] * 2 * p_i * (1 - p_i))
H_T   <- mean(H_T_l); H_S <- mean(H_S_l); H_o_all <- mean(rowMeans(geno == 1))
stopifnot(all.equal(1 - gl[["f_bar"]], H_T, tolerance = tol),
          all.equal(1 - gl[["f_til"]], H_S, tolerance = tol),
          all.equal(gl[["F_ST"]], (H_T - H_S) / H_T, tolerance = tol),
          all.equal(gl[["F_IS"]], 1 - H_o_all / H_S, tolerance = tol),
          all.equal(gl[["F_IT"]], 1 - H_o_all / H_T, tolerance = tol))

# ratio of locus means (the chapter's F_ST) against the mean of per-locus ratios;
# the latter over polymorphic loci only (a locus fixed in the pooled toy is 0/0).
# Monomorphic loci add 0 to both sums of the ratio of means, which is unchanged.
poly <- H_T_l > 0
fst_means <- c(ratio_of_means = (H_T - H_S) / H_T,
               mean_of_ratios = mean((H_T_l[poly] - H_S_l[poly]) / H_T_l[poly]))
stopifnot(!isTRUE(all.equal(fst_means[["ratio_of_means"]], fst_means[["mean_of_ratios"]])))

# the partition and the ratio identities, with the metapopulation G
stopifnot(all.equal(GD[["GD_T"]], GD[["GD_WI"]] + GD[["GD_BI"]] + GD[["GD_BS"]], tolerance = tol),
          all.equal(GD[["GD_WS"]], GD[["GD_WI"]] + GD[["GD_BI"]], tolerance = tol))
G_meta  <- (gl[["s_til"]] - gl[["f_til"]]) / (1 - gl[["f_til"]])
G_wmean <- sum(ct[["w"]] * bs[["G_i"]])
w_he    <- ct[["w"]] * (1 - diag(f_ct))                # G is the (1 - f_ii)-weighted mean
stopifnot(all.equal(G_meta, sum(w_he * bs[["G_i"]]) / sum(w_he), tolerance = tol))
F_ST    <- gl[["F_ST"]]
stopifnot(all.equal(GD[["GD_WI"]] / GD[["GD_T"]], (1 - G_meta) * (1 - F_ST), tolerance = tol),
          all.equal(GD[["GD_BI"]] / GD[["GD_T"]], G_meta * (1 - F_ST), tolerance = tol),
          all.equal(GD[["GD_WS"]] / GD[["GD_T"]], 1 - F_ST, tolerance = tol),
          all.equal(GD[["GD_BS"]] / GD[["GD_T"]], F_ST, tolerance = tol),
          # negative control, at the default tolerance 1.5e-8: the census mean fails
          !isTRUE(all.equal(GD[["GD_WI"]] / GD[["GD_T"]], (1 - G_wmean) * (1 - F_ST))))

# d_bar_ij = (s_i + s_j)/2 - f_ij against the literal double sum; per locus the
# distance between individuals l, l' is (s_l + s_l')/2 - f_ll' = (p_l - p_l')^2
P     <- geno / 2
idv   <- split(seq_len(nrow(P)), factor(pop))
d_lit <- matrix(0, 3, 3)
for (i in seq_along(idv)) for (j in seq_along(idv)) {
  for (l in idv[[i]]) for (l2 in idv[[j]])
    d_lit[i, j] <- d_lit[i, j] + mean((P[l, ] - P[l2, ])^2)
  d_lit[i, j] <- d_lit[i, j] / (length(idv[[i]]) * length(idv[[j]]))
}
d_bar <- outer(s_i, s_i, "+") / 2 - f_ct
# @eq-nei-distance, frequency form: sum_k (p_ki - p_kj)^2 / 2 over the two alleles
# is (p_i - p_j)^2 per biallelic locus, averaged over loci. Nei's D is recovered
# from the literal double sum, not from d_bar (which shares s_i, f with D_nei).
D_freq <- unname(vapply(seq_len(nrow(p_i)), function(j)
  rowMeans((p_i - p_i[rep(j, nrow(p_i)), , drop = FALSE])^2), numeric(nrow(p_i))))
stopifnot(all.equal(d_lit, d_bar, tolerance = tol),
          all.equal(unname(ct[["D_nei"]]), D_freq, tolerance = tol),
          all.equal(d_lit - outer(diag(d_lit), diag(d_lit), "+") / 2, D_freq,
                    tolerance = tol))

toy_tab <- fmt(c(G_meta = G_meta, G_wmean = G_wmean, GD))
toy_lab <- c(G_meta = "$G$, weighted by $N_i(1 - f_{ii})$", G_wmean = "$G$, census mean",
             GD_T = "$GD_T$", GD_WI = "$GD_{WI}$", GD_BI = "$GD_{BI}$",
             GD_WS = "$GD_{WS}$", GD_BS = "$GD_{BS}$")
knitr::kable(data.frame(Quantity = unname(toy_lab[names(toy_tab)]),
                        Value = unname(toy_tab)), row.names = FALSE, align = "lr")

#' 
#' The identities of @eq-f-stats-het and the mean of the individual coancestry matrix
#' hold to machine precision in the chunk. The ratio of locus means and the mean of
#' the per-locus ratios are not the same number: for $F_{ST}$ on this toy they are
#' `r fmt(fst_means[["ratio_of_means"]], 4)` and `r fmt(fst_means[["mean_of_ratios"]], 4)`,
#' and only the first obeys @eq-ratio-identities.
#' 
#' ### Why the partition changes the strategy by species {#sec-ct-species}
#' 
#' The three bullets below are this book's reading of what the partition implies
#' for different reproductive systems, not results of @caballero2002, whose model
#' is breeds of a domestic species and whose example is an imaginary allozyme-like
#' metapopulation; they note that the tools could also be applied to strains of
#' plants, forest trees or wild species [@caballero2002, p. 296]. Only two
#' statements in the bullets follow from the definitions: in a random-mating
#' population $GD_{WI} = \tilde H_o/2$ is a share $1 - G$ of $GD_{WS}$
#' (@eq-ratio-identities), a little over half at the baseline of
#' @eq-alpha-baseline; and $\tilde s = 1$ for inbred lines gives $GD_{WI} = 0$,
#' which the chunk of @tbl-toy-partition exhibits. What conserving means for each
#' system, and the regeneration advice, are judgement.
#' 
#' - **Outcrossers** (open-pollinated populations of maize and sunflower, forages,
#'   forest trees): $GD_{WI}$ is large, so much of the diversity sits inside the
#'   plants as heterozygosity. Under random mating heterozygosity is regenerated
#'   each generation from the allele frequencies, so the quantity the partition
#'   points to is $GD_{WS} = 1 - \tilde f$, a function of those frequencies, not
#'   heterozygosity itself. Regenerating with many individuals and balanced
#'   contributions slows its loss by drift (@sec-hp-drift and the effective-size
#'   result of @sec-ct-ne).
#' - **Selfers** (soybean, wheat, rice, beans) **and doubled-haploid or line collections**:
#'   $GD_{WI} \approx 0$, and all diversity is $GD_{BI} + GD_{BS}$, a function of
#'   the allele frequencies of the collection over its lines. The managed quantity
#'   is therefore an allele frequency over lines (in a hybrid programme, in each
#'   pool); heterozygosity is not a target. A pure line holds no diversity among
#'   its own plants, so regenerating it from few plants does not change $GD$ while
#'   it stays pure. Losing a line changes the frequencies, and @sec-ct-removal
#'   shows that the sign of that change is not fixed in advance.
#' - **Clonal crops** (potato, sugarcane, fruit trees): $GD_{WI}$ is high and
#'   **frozen** -- it does not decay by drift while the clone exists. The $N_e$
#'   algebra does not apply without adaptation.
#' 
#' A hybrid maize programme belongs to the second bullet, not the first: its
#' parents are inbred lines of two pools, so $GD_{WI} = 0$ (@tbl-keystone), even
#' though the open-pollinated populations those pools came from belong to the
#' first. Why it cannot manage diversity with a single number over both pools,
#' and needs $GD_{WS}$ and $GD_{BS}$ reported separately, is the drift argument
#' that follows. Take two closed pools A and B of equal weight, and write
#' $f_{AA}$, $f_{BB}$ and $f_{AB}$ for the coancestry within A, within B and
#' between them. (@sec-notation and `theta_pools()` write the same three
#' quantities, weighted by line usage, as $\theta_A$, $\theta_B$ and
#' $\theta_{AB}$; with usage weights equal to census weights they coincide.)
#' Under drift alone $f_{AB}$ is unchanged
#' in expectation while $f_{AA}$ and $f_{BB}$ rise, so an expected rise $\Delta$
#' in $\tilde f$ raises $\bar f$ by $\Delta/2$: $GD_{WS}$ falls by $\Delta$,
#' $GD_{BS}$ rises by $\Delta/2$, and $GD_T$ falls by only $\Delta/2$. A single
#' total understates the within-pool loss; @sec-heterosis-flat shows what the
#' between-pool gain is worth. The argument is for neutral drift in closed
#' pools; selection is not covered by it, and the pools are closed, so it is not
#' the asymptotic regime of @eq-ne-meta.
#' 
#' ## The worked example, reproduced {#sec-ct-example}
#' 
#' The metapopulation of @caballero2002 [pp. 292-293, Tables 1 and 2]: four
#' subpopulations of $N$ = 12, 4, 8, 6, three loci with 5, 3 and 3 alleles. The
#' authors describe it as "an imaginary example based on allele frequencies of
#' neutral genetic markers that could resemble allozyme data"; it is a teaching
#' matrix, not a measured population, and the multiallelic loci put it outside the
#' biallelic setting of the rest of the book. Its coancestry matrix, typed from
#' Table 2a of the paper (the ten distinct entries compared with the printed table).
#' The paper prints the 30 genotypes in its Table 1; this chapter chose not to type
#' them, so nothing below recomputes $\mathbf{f}$ from genotypes:
#' 
## -----------------------------------------------------------------------------
#| label: ct-example-f
f <- matrix(c(0.3391, 0.3021, 0.2535, 0.3229,
              0.3021, 0.8750, 0.3073, 0.3889,
              0.2535, 0.3073, 0.4766, 0.2483,
              0.3229, 0.3889, 0.2483, 0.3704), 4, 4, byrow = TRUE,
            dimnames = list(paste0("Sub", 1:4), paste0("Sub", 1:4)))
N <- c(12, 4, 8, 6)
w <- N / sum(N)

#' 
#' Note subpopulation 2: $f_{22} = `r f[2, 2]`$, so $H_e = `r 1 - f[2, 2]`$. It is
#' nearly fixed internally. Now the global quantities, with the paper's published
#' values beside them (@tbl-ct-example-global):
#' 
## -----------------------------------------------------------------------------
#| label: ct-example-global
f_bar <- drop(w %*% f %*% w)
f_til <- sum(w * diag(f))
s_til <- 0.7056                       # published; needs individual genotypes

computed  <- c(f_bar = f_bar, f_til = f_til, GD_T = 1 - f_bar,
               GD_WI = 1 - s_til, GD_BI = s_til - f_til, GD_BS = f_til - f_bar,
               F_ST = (f_til - f_bar) / (1 - f_bar))
published <- c(f_bar = 0.3256, f_til = 0.4535, GD_T = 0.6744, GD_WI = 0.2944,
               GD_BI = 0.2521, GD_BS = 0.1279, F_ST = 0.1897)
# rows computed from f alone must match to half a unit of the 4th decimal
from_f <- c("f_bar", "f_til", "GD_T", "GD_BS", "F_ST")
stopifnot(max(abs(computed[from_f] - published[from_f])) < 5e-5)
# the published partition must close: three 4-dp roundings, at most 1.5e-4
stopifnot(abs(sum(published[c("GD_WI", "GD_BI", "GD_BS")]) -
              published[["GD_T"]]) < 1.5e-4)
# the prose: GD_BS is less than a fifth of the total (F_ST = GD_BS / GD_T)
stopifnot(computed[["F_ST"]] < 0.2)
ct_glob <- data.frame(quantity = names(computed),
                      computed = round(unname(computed), 4),
                      published = unname(published))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-ct-example-global
#| tbl-cap: "Global quantities of the worked example of @caballero2002 (four subpopulations, $N$ = 12, 4, 8, 6), computed from the published coancestry matrix $\\mathbf{f}$ and census weights $N_i/N_T$, beside the published values. $\\bar f$: mean coancestry over all pairs; $\\tilde f$: within-subpopulation weighted mean coancestry; $GD_T$, $GD_{WI}$, $GD_{BI}$, $GD_{BS}$: the components of @eq-gd-partition; $F_{ST}$: @eq-f-stats. Computed $GD_{WI}$ and $GD_{BI}$ use the published $\\tilde s$, which needs individual genotypes, and therefore agree with the published values by construction."
#| echo: false
knitr::kable(data.frame(
  Quantity = c("$\\bar f$", "$\\tilde f$", "$GD_T$", "$GD_{WI}$", "$GD_{BI}$",
               "$GD_{BS}$", "$F_{ST}$"),
  Computed = ct_glob[["computed"]], Published = ct_glob[["published"]]),
  digits = 4)

#' 
#' The five values computed from $\mathbf{f}$ alone ($\bar f$, $\tilde f$, $GD_T$,
#' $GD_{BS}$, $F_{ST}$) reproduce the published ones within half a unit of the
#' fourth decimal, and the chunk asserts it. The chunk also asserts that the
#' published $GD_{WI}$, $GD_{BI}$ and $GD_{BS}$ sum to the published $GD_T$, a
#' check of the paper's internal consistency. The computed $GD_{WI}$ and
#' $GD_{BI}$ are not a check: they are derived
#' from the published $\tilde s$, which needs the individual genotypes of Table 1,
#' not typed here, so they agree by construction. Note that $GD_{BS}$ is only
#' `r round(100 * computed[["F_ST"]])` % of the total:
#' the between-subpopulation divergence, the mean distance $\bar D$ and the only
#' component built from distances alone, accounts for less than a fifth of the
#' diversity of these `r sum(N)` individuals.
#' 
## -----------------------------------------------------------------------------
#| label: ct-example-corrected
# Plug-in diagonal against the sample-size-corrected one (callout of
# @sec-ct-notation): (2 N_i f_ii - 1)/(2 N_i - 1) multiplies 1 - f_ii by
# 2 N_i/(2 N_i - 1), the factor that removes the bias of @eq-alpha-baseline.
f_c <- f
diag(f_c) <- (2 * N * diag(f) - 1) / (2 * N - 1)
stopifnot(all.equal(1 - diag(f_c), (1 - diag(f)) * 2 * N / (2 * N - 1), tolerance = 1e-12))
fst_gdbs <- function(ff) {
  fb <- drop(w %*% ff %*% w); ft <- sum(w * diag(ff))
  c(F_ST = (ft - fb) / (1 - fb), GD_BS = ft - fb)
}
fc_cmp <- rbind(plug_in = fst_gdbs(f), corrected = fst_gdbs(f_c))
stopifnot(all.equal(fc_cmp["plug_in", ], computed[c("F_ST", "GD_BS")], tolerance = 1e-12),
          all(fc_cmp["corrected", ] < fc_cmp["plug_in", ]))

# @eq-fst-null, n - 1 over 2 N_T - 1, against a simulation: samples of the
# example's sizes from ONE random-mating population (biallelic, m_0 loci),
# through ct_partition(). Estimate: ratio of the means over draws of
# f_til - f_bar and of 1 - f_bar (the ratio of expectations), with its
# delta-method s.e. over the R_0 independent draws. Tolerance: 3 s.e.
fst0  <- (length(N) - 1) / (2 * sum(N) - 1)
R_0   <- 100; m_0 <- 2000
pop_0 <- rep(rownames(f), N)
set.seed(42)
p_0 <- stats::runif(m_0, 0.05, 0.95)
nd  <- vapply(seq_len(R_0), function(r) {
  g  <- matrix(stats::rbinom(sum(N) * m_0, 2, rep(p_0, each = sum(N))), sum(N))
  gl <- ct_partition(g, pop_0)[["global"]]
  c(num = gl[["f_til"]] - gl[["f_bar"]], den = 1 - gl[["f_bar"]])
}, numeric(2))
fst0_sim <- mean(nd["num", ]) / mean(nd["den", ])
fst0_se  <- stats::sd(nd["num", ] - fst0_sim * nd["den", ]) / (sqrt(R_0) * mean(nd["den", ]))
stopifnot(abs(fst0_sim - fst0) < 3 * fst0_se)

#' 
#' That is a description of the genotyped set (callout of @sec-ct-notation). Read
#' as an estimate for the subpopulations they were drawn from, it has to be set
#' against sampling. If the four samples were drawn independently from one
#' undifferentiated random-mating population, the plug-in $f_{ii}$ would exceed
#' $P = \sum_k p_k^2$ by $(1 - P)/(2N_i)$ in expectation while $f_{ij}$, $i \ne j$,
#' would not, so with census weights
#' $\mathbb{E}[\tilde f] = P + (1 - P)\,n/(2N_T)$ and
#' $\mathbb{E}[\bar f] = P + (1 - P)/(2N_T)$, and the ratio of expectations is
#' $$F_{ST}^{\,0} \;=\; \frac{\mathbb{E}[\tilde f - \bar f]}{\mathbb{E}[1 - \bar f]}
#'   \;=\; \frac{n - 1}{2N_T - 1},$$ {#eq-fst-null}
#' `r f3(fst0)` for these sizes ($n = `r length(N)`$,
#' $N_T = `r sum(N)`$), whatever the allele frequencies (simulated in the chunk
#' `ct-example-corrected`: `r sprintf("%.4f", fst0_sim)`, s.e.
#' `r sprintf("%.4f", fst0_se)`). Correcting each diagonal entry to
#' $(2N_i f_{ii} - 1)/(2N_i - 1)$, which makes $1 - f_{ii}$ unbiased under random
#' mating within the subpopulation (@eq-alpha-baseline), moves $F_{ST}$ from
#' `r f3(fc_cmp["plug_in", "F_ST"])` to `r f3(fc_cmp["corrected", "F_ST"])` and
#' $GD_{BS}$ from `r f3(fc_cmp["plug_in", "GD_BS"])` to
#' `r f3(fc_cmp["corrected", "GD_BS"])`. The example's $F_{IS}$ of
#' $-0.0775$ [@caballero2002, Table 2b] departs from random mating, so the
#' correction is an approximation here, not an exact estimator. Which reading
#' applies depends on whether the $N_i$ individuals are the whole subpopulation or
#' a sample of it, which the paper's imaginary example does not settle.
#' 
#' ### Removing an accession can *increase* diversity {#sec-ct-removal}
#' 
#' @tbl-ct-loss gives the effect on $GD_T$ of removing each subpopulation in turn.
#' 
## -----------------------------------------------------------------------------
#| label: ct-example-loss
res <- list(f = f, by_subpop = data.frame(N = N))
lg  <- cbind(ct_loss_gain(res),
             delta_pct_equal = ct_loss_gain(res, "equal")[["delta_pct"]])
D_nei <- outer(diag(f), diag(f), "+") / 2 - f
lg[["dist"]] <- drop(D_nei %*% w)          # mean distance to the metapopulation
# the prose: f_22 is the largest diagonal entry, subpopulation 2 is the most
# distant, and removing it raises GD_T (census and equal weights) while removing
# any other lowers it
stopifnot(which.max(diag(f)) == 2, which.max(lg[["dist"]]) == 2,
          lg[["delta_pct"]][2] > 0, all(lg[["delta_pct"]][-2] < 0),
          lg[["delta_pct_equal"]][2] > 0, all(lg[["delta_pct_equal"]][-2] < 0))

# @eq-fbar-decomp: weighted brackets sum to f_bar; bracket = f_ii/2 - f_til/2 + f_i.
f_i.    <- drop(f %*% w)
bracket <- diag(f) - drop(D_nei %*% w)
stopifnot(all.equal(sum(w * bracket), f_bar, tolerance = 1e-12),
          all.equal(bracket, diag(f) / 2 - f_til / 2 + f_i., tolerance = 1e-12),
          all(w * bracket > 0),                          # all four positive
          which.max(w * bracket) == which.min(lg[["delta_pct"]]),  # largest = costliest
          which.max(w * bracket) == 1,
          bracket[3] > f_bar, lg[["delta_pct"]][3] < 0)  # above f_bar, removal still a loss

# @eq-removal-criterion: f_bar without i, rescaled weights, against ct_loss_gain();
# the sign of the criterion is the sign of the change, census and equal weights
removal_crit <- function(weights) {
  ww <- if (weights == "census") w else rep(1 / length(N), length(N))
  fb <- drop(ww %*% f %*% ww); fi <- unname(drop(f %*% ww)); fii <- unname(diag(f))
  stopifnot(all.equal(1 - (fb - 2 * ww * fi + ww^2 * fii) / (1 - ww)^2,
                      ct_loss_gain(res, weights)[["GD_without"]], tolerance = 1e-12))
  2 * fi - ww * fii - fb * (2 - ww)
}
crit <- cbind(census = removal_crit("census"), equal = removal_crit("equal"))
stopifnot(identical(sign(crit[, "census"]), sign(lg[["delta_pct"]])),
          identical(sign(crit[, "equal"]), sign(lg[["delta_pct_equal"]])))

# the paper's split of the change on removing subpopulation 2 (Table 3, cols 3-4):
# change in 1 - f_til (within) and in D_bar = f_til - f_bar (between), % of GD_T
split_removal <- function(ww, i) {
  gd <- function(ff, v) c(within = 1 - sum(v * diag(ff)),
                          between = sum(v * diag(ff)) - drop(v %*% ff %*% v))
  k <- setdiff(seq_along(ww), i)
  g0 <- gd(f, ww); g1 <- gd(f[k, k, drop = FALSE], ww[k] / sum(ww[k]))
  100 * (g1 - g0) / sum(g0)
}
wb2 <- rbind(census = split_removal(w, 2),
             equal  = split_removal(rep(1 / length(N), length(N)), 2))
stopifnot(all.equal(rowSums(wb2), c(census = lg[["delta_pct"]][2],
                                    equal = lg[["delta_pct_equal"]][2]), tolerance = 1e-12),
          all(wb2[, "within"] > 0), all(wb2[, "between"] < 0),
          # census: the printed +9.6 / -7.8 to half a unit of the printed digit.
          # Equal: signs only; within is 18.64 against the printed 18.7.
          all(abs(wb2["census", ] - c(9.6, -7.8)) < 0.05))

# the same split for all four subpopulations against Table 3 as printed
# (column 3 census, column 4 equal); an entry reproduces if it rounds to it
split_all <- function(ww) t(sapply(seq_along(ww), function(i) split_removal(ww, i)))
wb_all <- list(census = split_all(w), equal = split_all(rep(1 / length(N), length(N))))
wb_printed <- list(
  census = cbind(within = c(-11.3, 9.6, -1.2, -3.1), between = c(4.7, -7.8, -5.1, 2.3)),
  equal  = cbind(within = c(-9.1, 18.7, -1.9, -7.7), between = c(2.3, -12.2, -5.1, 4.1)))
wb_bad <- sapply(names(wb_all), function(k)
  sum(abs(wb_all[[k]] - wb_printed[[k]]) >= 0.05))
stopifnot(identical(sign(wb_all[["equal"]]), sign(wb_printed[["equal"]])),
          # census, subpopulation 3: the printed within part has the wrong sign,
          # and only the recomputed pair adds up to the printed total -3.9
          wb_all[["census"]][3, "within"] > 0,
          abs(sum(wb_all[["census"]][3, ]) - (-3.9)) < 0.05,
          abs(sum(wb_printed[["census"]][3, ]) - (-3.9)) > 1)

# the same removal with the sample-size-corrected diagonal (`ct-example-corrected`)
lg_c <- ct_loss_gain(list(f = f_c, by_subpop = data.frame(N = N)))
stopifnot(lg_c[["delta_pct"]][2] > 0)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-ct-loss
#| tbl-cap: "Effect of removing each subpopulation of the worked example of @caballero2002 on the gene diversity of the metapopulation, $GD_T = 1 - \\bar f$, computed from the published $\\mathbf{f}$. The change is relative to $GD_T$ of all four subpopulations, with census weights $N_i/N_T$ or equal weights; a positive change means removal raises diversity. The last column is the mean Nei minimum distance to the metapopulation, $\\sum_j D_{ij} N_j/N_T$ (@eq-nei-distance)."
#| echo: false
knitr::kable(data.frame(
  Subpopulation = lg[["pop"]], GD_without = lg[["GD_without"]],
  delta_pct = lg[["delta_pct"]], delta_pct_equal = lg[["delta_pct_equal"]],
  dist = lg[["dist"]]),
  digits = c(0, 4, 2, 2, 4),
  col.names = c("Subpopulation", "$GD_T$ without it (census)",
                "Change, census (%)", "Change, equal (%)",
                "Mean distance to the metapopulation"))

#' 
#' The number to look at is subpopulation 2. Its mean distance to the
#' metapopulation, $\sum_j D_{2j} N_j/N_T$ (last column of @tbl-ct-loss), is the
#' largest of the four; @caballero2002 [p. 293] identify it as "the subpopulation
#' with the largest overall distance with all the others". A method that ranks
#' accessions for conservation by distance alone would put it first. The Weitzman
#' method is such a method, as @caballero2002 [p. 293] and @toro2005 [§3d]
#' describe it: it builds a diversity function from the distances between
#' subpopulations alone and scores each subpopulation by the loss of that function
#' when it is removed, a larger loss meaning a higher conservation priority.
#' Because it uses no within-subpopulation variation, a removal always gives a
#' loss, and it ignores subpopulation sizes, so the authors compare it with the
#' equal-weights column [@caballero2002, p. 293]. Their Weitzman analysis uses
#' Reynolds' distance, $D_{ij}/(1 - f_{ij})$ [@caballero2002, p. 293], not the Nei
#' distance of this table, and gives subpopulation 2 the largest loss ($-65.5$ %)
#' with subpopulation 3 close behind ($-63.3$ %) [@caballero2002, Table 3,
#' column 5]; the authors report that Nei's minimum and standard distances gave
#' very similar results, not shown. Those percentages are changes in the Weitzman
#' diversity function, not in $GD_T$; what they share with @tbl-ct-loss is the
#' decision each recommends. The coancestry analysis says removing subpopulation 2
#' **raises** $GD_T$ by `r fmt(lg[["delta_pct"]][2], 1)` % (census weights) or
#' `r fmt(lg[["delta_pct_equal"]][2], 1)` % (equal weights).
#' 
#' The allocation of @eq-fbar-decomp does not explain this. Its four weighted
#' brackets are all positive, and the largest belongs to subpopulation 1, whose
#' removal lowers $GD_T$ the most; subpopulation 3 has a bracket above $\bar f$
#' and its removal still lowers $GD_T$. The criterion that does decide is
#' @eq-removal-criterion, whose four signs are those of @tbl-ct-loss. The paper's
#' own explanation is the split of the change in $GD_T = (1 - \tilde f) + \bar D$
#' on removal into its within-subpopulation part, the change in $1 - \tilde f$,
#' and its between part, the change in $\bar D$ [@caballero2002, pp. 292-293 and
#' Table 3, columns 3 and 4]. For subpopulation 2 the published $\mathbf f$ gives
#' $`r sprintf("%+.2f", wb2["census", "within"])`$ % within and
#' $`r sprintf("%+.2f", wb2["census", "between"])`$ % between with census weights,
#' which the paper prints as $+9.6$ and $-7.8$ %, and
#' $`r sprintf("%+.2f", wb2["equal", "within"])`$ % and
#' $`r sprintf("%+.2f", wb2["equal", "between"])`$ % with equal weights, which it
#' prints as $+18.7$ and $-12.2$ %: the equal-weights within part does not
#' reproduce at the printed digit (the other differences are listed in the paragraph
#' of this section that opens "Two limits on this result"), and the signs, on which the argument rests, reproduce for both
#' weightings (asserted in `ct-example-loss`). Removing it lowers $\bar D$, as a
#' distance method expects, but raises
#' $1 - \tilde f$ by more, because its $f_{22} = `r f[2, 2]`$ leaves the
#' within-subpopulation mean. A method that scores accessions by
#' between-subpopulation distances alone sees only the second part. And
#' $D_{2j}$ itself contains $f_{22}/2$ (@eq-nei-distance), so the subpopulation
#' is distant from the others in part *because* it is internally nearly fixed.
#' What produced the near-fixation (a small sample
#' of $N_2 = 4$ plants, a founder effect, drift in the source population,
#' selection) cannot be inferred from a coancestry matrix, and the example is
#' imaginary; the chapter does not claim a cause.
#' 
#' Two limits on this result. First, the published $\mathbf f$ does not reproduce
#' Table 3 of the paper everywhere at its printed digit. In the totals, the
#' equal-weights column of @tbl-ct-loss gives
#' `r fmt(lg[["delta_pct_equal"]][1], 2)` and `r fmt(lg[["delta_pct_equal"]][3], 2)` %
#' for subpopulations 1 and 3 where the paper's unweighted column (Table 3,
#' column 4) prints $-6.8$ and $-7.0$ %; the other two totals agree to the printed
#' digit. In the within and between parts of the same column,
#' `r wb_bad[["equal"]]` of the `r length(wb_all[["equal"]])` entries do not round to the printed values,
#' the $+18.7$ % quoted above among them, although every sign agrees. In the
#' census column (column 3), `r wb_bad[["census"]]` of the `r length(wb_all[["census"]])` do not, both for
#' subpopulation 3: the printed within part, $-1.2$ %, has the opposite sign of the
#' recomputed $`r sprintf("%+.2f", wb_all[["census"]][3, "within"])`$ %, and only
#' the recomputed pair adds up to the printed total of $-3.9$ %, which suggests a
#' sign misprint. The cause of the other differences was not established, and
#' nothing here rests on them: the argument uses the signs for subpopulation 2.
#' Second, the result is a property of the genotyped individuals (callout
#' of @sec-ct-notation). With the diagonal corrected for sample size as in @sec-ct-example, the
#' removal of subpopulation 2 still raises $GD_T$, by
#' `r sprintf("%.2f", lg_c[["delta_pct"]][2])` % with census weights,
#' so the sign is not an artefact of the plug-in bias of $f_{22}$ at $N_2 = 4$.
#' 
#' Only a qualified form of the pattern is reported for the reanalysis of eleven
#' European pig breeds of @laval2000 in
#' @caballero2002 [Table 5, column 3]: FRBA (Basque, France; the breed codes are defined in the footnote to
#' Table 4 of @caballero2002), the breed with the largest Weitzman
#' loss ($-15.2$ %), shows $+0.67$ % when removed, the value also given in the
#' corrected form of @toro2005 [Table 4]. These values are quoted from the tables,
#' not recomputed. In that column the breeds are not weighted by their
#' effective sizes. Column 6 weights them, and omits SELR (Swedish Landrace,
#' Sweden) and SEWP (European Wild Pig, Sweden), for which no
#' effective size is available; there FRBA is $-0.0$ %. The authors write that
#' weighting by size "might be desirable" [@caballero2002, p. 295]. The
#' $+0.67$ % is therefore the result without effective-size weighting, and not the
#' only one the paper reports.
#' 
#' ::: {.callout-note}
#' ## What this does and does not license
#' 
#' For a genebank: a rare accession with few plants and high homozygosity -- the
#' archetypal "unique" accession on a distance tree -- may be one whose removal
#' raises $GD_T$ (@eq-removal-criterion). That does **not** mean discard it:
#' $GD_T$ is a neutral-marker quantity and says nothing of what its alleles are
#' worth (@sec-ct-caveats). It means that replicating it into a core collection
#' because it looks distinct adds coancestry rather than diversity. Regenerating
#' it at larger $N$ slows further drift inside it; it does not lower its present
#' $f_{ii}$ or restore alleles already lost, and for a small accession the plug-in
#' $f_{ii}$ is itself inflated by sampling (callout of @sec-ct-notation). These
#' are this book's reading, not results of @caballero2002.
#' :::
#' 
#' ### Optimal contributions {#sec-ct-oc}
#' 
#' Maximising $GD_T = 1 - \sum_{i,j} f_{ij} c_i c_j$ subject to $c_i \ge 0$ and
#' $\sum_i c_i = 1$ is a quadratic programme:
#' 
## -----------------------------------------------------------------------------
#| label: ct-example-oc
oc <- optimal_contributions(f)
stopifnot(identical(unname(round(oc[["c_i"]], 3)), c(0.522, 0, 0.270, 0.208)),
          oc[["c_i"]][2] == 0)

# The same programme with the corrected diagonal of `ct-example-corrected`:
# f_c is indefinite, so the convex QP does not apply. Exhaustive search over
# the simplex grid of step 1/K_grid (four subpopulations: O(K_grid^3) points).
grid_oc <- function(ff, K) {
  stopifnot(nrow(ff) == 4)
  best <- list(GD = -Inf)
  for (a in 0:K) {
    bc <- expand.grid(b = 0:(K - a), c = 0:(K - a))
    bc <- bc[bc[["b"]] + bc[["c"]] <= K - a, , drop = FALSE]
    C  <- cbind(a, bc[["b"]], bc[["c"]], K - a - bc[["b"]] - bc[["c"]]) / K
    GD <- 1 - rowSums((C %*% ff) * C)
    j  <- which.max(GD)
    if (GD[[j]] > best[["GD"]]) best <- list(GD = GD[[j]], c = unname(C[j, ]))
  }
  best
}
K_grid <- 200
ev_c   <- eigen(f_c, symmetric = TRUE, only.values = TRUE)[["values"]]
# the grid search against the QP on the plug-in f (its oracle): never above the
# QP optimum, and within one grid step of the QP solution
oc_grid <- grid_oc(f, K_grid)
stopifnot(min(ev_c) < 0,
          oc_grid[["GD"]] <= oc[["GD_max"]] + 1e-8,
          max(abs(oc_grid[["c"]] - oc[["c_i"]])) <= 1 / K_grid)
oc_c     <- grid_oc(f_c, K_grid)
gd_plug_c <- 1 - drop(oc[["c_i"]] %*% f_c %*% oc[["c_i"]])   # plug-in c, corrected f
stopifnot(oc_c[["GD"]] > gd_plug_c)

#' 
#' Subpopulation 2 receives weight **zero** (computed
#' $\mathbf{c} = (`r paste(formatC(oc[["c_i"]], format = "f", digits = 3), collapse = ",\\, ")`)$), and total
#' diversity rises from `r fmt(1 - f_bar, 4)` to `r fmt(oc[["GD_max"]], 4)`, a gain of
#' `r fmt(100 * (oc[["GD_max"]] - (1 - f_bar)) / (1 - f_bar), 1)` %. Rounded to three decimals the
#' solution equals the published $\mathbf{c} = (0.522,\, 0,\, 0.270,\, 0.208)$
#' of @caballero2002; the chunk asserts it.
#' 
#' This vector is not robust to the estimator of $f_{ii}$ (callout of
#' @sec-ct-notation). With the sample-size-corrected diagonal of the worked example
#' the matrix is no longer positive definite (smallest eigenvalue
#' $`r f3(min(ev_c))`$), so the
#' programme loses the convex form solved above; searched on a grid of step
#' `r 1 / K_grid` over the simplex, its maximiser is
#' $\mathbf{c} = (`r paste(round(oc_c[["c"]], 3), collapse = ",\\, ")`)$, and the
#' plug-in $\mathbf{c}$ scores `r f3(oc_c[["GD"]] - gd_plug_c)` below it on the corrected $GD_T$. The
#' contributions describe the genotyped individuals; as a plan for the
#' subpopulations they stand for, they depend on whether those individuals are a
#' census or a sample.
#' 
#' Three direct uses in plant breeding:
#' 
#' - **Base population for recurrent selection.** $c_i$ gives the seed proportion
#'   from each source that maximises the neutral-marker $GD_T$ of the base. (In
#'   this bullet $k$ indexes biallelic loci.) With
#'   $f_{ij}$ built from population frequencies (@sec-ct-fij), $GD_T = 1 - \sum_{i,j}
#'   f_{ij} c_i c_j$ is the mean over loci of $2\bar p_k \bar q_k$, where $\bar p_k
#'   = \sum_i c_i p_{ik}$ is the frequency of the mixture and $\bar q_k = 1 - \bar
#'   p_k$; it keeps the between-source term in full. If the mixture is intermated
#'   to Hardy-Weinberg proportions, the variance of the 0/0.5/1 genotype at locus
#'   $k$ is $\bar p_k \bar q_k / 2$, so the genic variance of the base
#'   (@eq-response-genic, additive action; the variance is that of the mean of two
#'   alleles, each Bernoulli($\bar p_k$)) is
#'   $\sum_k \beta_k^2 \bar p_k \bar q_k / 2$. With effects of equal size
#'   $\beta$ at every one of the $m$ loci and markers whose frequencies represent
#'   those of the quantitative trait loci, that is $m \beta^2 GD_T / 4$:
#'   maximising $GD_T$ maximises genic variance; with unequal effects the two
#'   differ by the squared-effect weighting. The case is different when the
#'   candidates are A $\times$ B hybrids of two pools that are never intermated:
#'   @sec-response, which derives the hybrid case and restates the case above as
#'   its limit with equal pool frequencies, shows that, for an additive trait (no
#'   dominance, no epistasis) over the complete A $\times$ B factorial of inbred
#'   parent lines, their genic variance contains only the within-pool part of gene
#'   diversity, weighted locus by locus by squared effect, not the between-pool
#'   term. In both cases
#'   neither $GD_T$ nor the genic variance, being functions of allele frequencies
#'   and not of haplotypes, sees linkage disequilibrium.
#' - **Core collection.** The quadratic programme can be solved directly with
#'   operational constraints ($c_i \le$ multiplication capacity, $c_i \ge$ a policy
#'   minimum for accessions of cultural importance) in place of clustering
#'   heuristics plus proportional sampling. No comparison of the two is made here,
#'   so this is an option with a stated objective, not a demonstrated improvement.
#' - **Optimal contribution selection.** Here $\mathbf{c}$ and $\mathbf{f}$ change
#'   object: $\mathbf{c}$ is the vector of contributions of the $N$ *candidates*
#'   and $\mathbf{f}$ their $N \times N$ coancestry matrix, not the contributions
#'   and the $n \times n$ matrix of subpopulations above. @meuwissen1997 maximises
#'   $\mathbf{c}'\mathbf{u}$ subject to a bound on the group coancestry
#'   $\mathbf{c}'\mathbf{f}\mathbf{c}$, with $\mathbf{u}$ the vector of the
#'   candidates' selection-criterion values (estimated breeding values in
#'   @meuwissen1997, the multi-trait index $u_i$ in @sec-ocs); its Lagrangian form is
#'   $\max \mathbf{c}'\mathbf{u} - \lambda\,\mathbf{c}'\mathbf{f}\mathbf{c}$,
#'   $\lambda \ge 0$. This chapter is
#'   the case $\lambda \to \infty$, pure diversity. A breeder operates in the middle
#'   of the curve -- which is @sec-ocs.
#' 
#' ## Equal contributions and effective size {#sec-ct-ne}
#' 
#' Minimising $\bar f$ maximises the status number $N_s = 1/(2\bar f)$
#' [@lindgren1997] by definition. With census weights $N_i/N_T$, $\bar f$ is the
#' mean of the individual coancestry matrix over all pairs, diagonal included,
#' which is the group coancestry $\theta_S$ of the whole set $S$ (@sec-coancestry)
#' whatever the subdivision; this $N_s$ is then the $1/(2\theta_S)$ of that
#' chapter, and @tbl-keystone writes $GD_T = 1 - \bar f$ as $1 - \theta_S$
#' (asserted in `tbl-keystone-check`). That chapter's range $N_s \in [1/2, 1]$ is a
#' property of biallelic markers ($\theta_S \ge 1/2$); the multiallelic worked
#' example of this chapter is not on it: $N_s = 1/(2\bar f) =
#' `r fmt(1 / (2 * f_bar), 2)`$ for its `r sum(N)` individuals, and in neither case is $N_s$ a
#' head count.
#' $N_s$ is a static function of the current
#' coancestry; the effective size $N_e$ is defined from the *rate* at which
#' inbreeding or coancestry rises across generations (@eq-hp-drift,
#' @sec-hp-drift), so the two are not the same
#' quantity, and lowering $\bar f$ today does not by itself fix $N_e$.
#' 
#' What links contributions to $N_e$ is the asymptotic metapopulation effective
#' size of @caballero2002 [Eq. 14], in the form restated by @toro2005 [§5a]:
#' 
#' $$N_e \approx \frac{2Nn}{(V_W + V_B + 1)(1 - F_{ST})},$$ {#eq-ne-meta}
#' 
#' with $n$ subpopulations of equal size $N$. $V_W$ and $V_B$ are the asymptotic
#' variances of the long-term genetic contributions of individuals within
#' subpopulations and of the subpopulations themselves, on the scale of
#' @caballero2002 [p. 296]: there, with random mating within subpopulations,
#' $V_W = S_W^2/2$, $S_W^2$ the variance of the number of offspring of an
#' individual, so Poisson family sizes ($S_W^2 = 2$) give $V_W = 1$, and $V_B = 0$
#' when every subpopulation contributes equally.
#' Eq. 14 of @caballero2002 has $(1 - F_{IT})$ in place of $(1 - F_{ST})$, and
#' $(1 - F_{IT}) = (1 - F_{IS})(1 - F_{ST})$: @eq-ne-meta is the case
#' $F_{IS} = 0$, random mating within subpopulations, which is its stated
#' assumption [@toro2005, §5a]. The model is a metapopulation of $n$ subpopulations of constant size
#' $N$ with "any constant degree of migration" among them and discrete
#' generations; Eq. 14 is derived "assuming large $Nn$ and using a linear
#' approximation" [@caballero2002, p. 296], and the formula holds only after enough
#' generations for $N_e$ and $F_{ST}$ to
#' reach their asymptotes. Two consequences. First, $F_{ST}$ here is the
#' asymptotic value of that metapopulation; it depends itself on the contribution
#' variances and on migration, and for closed pools (the drift paragraph of @sec-ct-species)
#' it tends to 1, so the factor $1/(1 - F_{ST})$ grows without bound and
#' @eq-ne-meta returns an unbounded $N_e$ for the metapopulation as a whole. That is
#' the reading @caballero2002 [p. 298] give for a population subdivided
#' permanently: "the lines will become completely inbred but genetic drift will be
#' minimised as different alleles will be fixed in the different groups". It says
#' nothing about the rate at which each closed pool drifts, which is what that
#' drift paragraph uses; the paragraph does not rest on @eq-ne-meta. Second, the comparison below holds
#' the same $F_{ST}$ on both sides, which an intervention on the contributions of a
#' subdivided population does not do: it changes $F_{ST}$ as well, so the factor
#' it delivers there is not the fixed-$F_{ST}$ factor, and this chapter does not
#' compute it. It does not apply as written to pools of inbred
#' or doubled-haploid lines, where $F_{IS} \ne 0$ and where the sampling unit is
#' one allele copy per line rather than two per plant (@sec-hp-drift). With random
#' (Poisson) contributions within
#' subpopulations and equal contributions of the subpopulations ($V_W = 1$,
#' $V_B = 0$) @eq-ne-meta gives $Nn/(1 - F_{ST})$; equalising contributions within
#' subpopulations ($V_W = 0$, $V_B = 0$) gives $2Nn/(1 - F_{ST})$, **double** at
#' the same $F_{ST}$.
#' 
## -----------------------------------------------------------------------------
#| label: ne-equal-seed
ne_fm  <- function(N, Vk) 4 * N / (2 + Vk)           # 4N/(2 + S_W^2); Falconer & Mackay (1996), unverified
ne_ct  <- function(N, VW) 2 * N / (VW + 1)            # @eq-ne-meta, n = 1, F_ST = 0
N0     <- 100
V_k    <- c(random = 2, mother_once = 1, both_once = 0)  # variance of gametes per plant
ne_th  <- ne_ct(N0, V_k / 2)
# the two forms agree: algebra with V_W = V_k / 2, not evidence about N_e
stopifnot(all.equal(ne_fm(N0, V_k), ne_th, tolerance = 1e-12))
ne_gain <- c(seed_only = ne_th[["mother_once"]] / ne_th[["random"]],
             both      = ne_th[["both_once"]]   / ne_th[["random"]])
stopifnot(all.equal(ne_gain[["seed_only"]], 4 / 3, tolerance = 1e-12),
          all.equal(ne_gain[["both"]], 2, tolerance = 1e-12))
# design of the oracle `ne-gene-dropping`: pedigrees per scheme, generations,
# loci, and the tolerance on the slope in Monte Carlo standard errors
R_ne <- 30; T_ne <- 25; L_ne <- 500; tol_z_ne <- 3

#' 
#' The chunk `ne-equal-seed` is the formula (its `V_k` is the $S_W^2$ of the
#' text). The chunk `ne-gene-dropping` is the oracle: literal gene
#' dropping in $N = `r N0`$ monoecious diploids with $m = `r L_ne`$ unlinked biallelic loci
#' starting at $p = 1/2$, over `r T_ne` generations. In each generation every
#' offspring takes one gamete (a random one of the two alleles at each locus,
#' independently across loci) from its mother and one from its father; the schemes
#' differ only in how mothers and fathers are chosen (selfing is possible in all
#' three): independently at random ($S_W^2 = 2$), every plant mother of exactly one offspring and the father
#' at random ($S_W^2 = 1$), every plant mother of exactly one offspring and father
#' of exactly one ($S_W^2 = 0$); $S_W^2$ is the variance of the number of gametes a
#' plant contributes, which for a monoecious plant is its number of offspring
#' counted as mother and as father. The gene diversity $H_t$ (the mean of $2pq$ over loci)
#' decays in expectation as $(1 - 1/(2N_e))^t$, which is @eq-hp-drift with
#' $n_{gam} = 2N_e$, so $N_e$ is read from the slope of $\log H_t$,
#' one slope per independent pedigree (`r R_ne` per scheme), inverted exactly:
#' $N_e = 1/(2(1 - e^{\text{slope}}))$. The comparison is made on the slope, against its
#' Monte Carlo standard error over the `r R_ne` pedigrees, with tolerance
#' `r tol_z_ne` standard errors.
#' The random scheme, with $N_e = N$, is the baseline that @sec-hp-drift already
#' checks at another scale; the two equalised schemes are what this chapter adds.
#' 
## -----------------------------------------------------------------------------
#| label: ne-gene-dropping
drop_genes <- function(N, L, T, scheme) {
  Z <- apply(matrix(rep(0:1, each = N), 2 * N, L), 2, sample)   # p = 1/2 at every locus
  A <- Z[seq_len(N), , drop = FALSE]; B <- Z[N + seq_len(N), , drop = FALSE]
  het    <- function() { p <- (colSums(A) + colSums(B)) / (2 * N); mean(2 * p * (1 - p)) }
  gamete <- function(par) {
    u <- matrix(stats::runif(N * L) < 0.5, N, L)
    ifelse(u, A[par, , drop = FALSE], B[par, , drop = FALSE])
  }
  H <- numeric(T + 1); H[1] <- het()
  for (t in seq_len(T)) {
    mo <- if (scheme == "random") sample.int(N, N, replace = TRUE) else sample.int(N)
    fa <- if (scheme == "both_once") sample.int(N) else sample.int(N, N, replace = TRUE)
    nA <- gamete(mo); nB <- gamete(fa); A <- nA; B <- nB
    H[t + 1] <- het()
  }
  H
}
ne_of_slope <- function(s) 1 / (2 * (1 - exp(s)))
ne_obs <- vapply(names(V_k), function(sc) {
  set.seed(100 + match(sc, names(V_k)))                   # one seed per scheme
  slope <- vapply(seq_len(R_ne), function(r)
    stats::cov(0:T_ne, log(drop_genes(N0, L_ne, T_ne, sc))) / stats::var(0:T_ne), 0)
  s_hat <- mean(slope); s_se <- stats::sd(slope) / sqrt(R_ne)
  s_th  <- log(1 - 1 / (2 * ne_th[[sc]]))                 # slope implied by the formula
  c(Ne = ne_of_slope(s_hat),
    se = abs(ne_of_slope(s_hat - s_se) - ne_of_slope(s_hat + s_se)) / 2,
    z  = (s_hat - s_th) / s_se)
}, numeric(3))
stopifnot(all(abs(ne_obs["z", ]) < tol_z_ne))

#' 
#' The measured $N_e$ is `r sprintf("%.1f", ne_obs["Ne", "random"])`
#' ($\pm$ `r sprintf("%.1f", ne_obs["se", "random"])`) for random contributions,
#' `r sprintf("%.1f", ne_obs["Ne", "mother_once"])` ($\pm$ `r sprintf("%.1f", ne_obs["se", "mother_once"])`)
#' when each plant is mother once and `r sprintf("%.1f", ne_obs["Ne", "both_once"])`
#' ($\pm$ `r sprintf("%.1f", ne_obs["se", "both_once"])`) when it is mother once and father once,
#' against `r sprintf("%.1f", ne_th[["random"]])`, `r sprintf("%.1f", ne_th[["mother_once"]])` and
#' `r sprintf("%.1f", ne_th[["both_once"]])` from the formula; the largest deviation of the
#' slope is `r sprintf("%.1f", max(abs(ne_obs["z", ])))` standard errors. That is the
#' single-population case ($n = 1$, $F_{IS} = 0$) of @eq-ne-meta, and nothing more.
#' 
#' The doubling assumes that each individual's contribution is equalised as
#' both female and male parent, which needs controlled pollination. In the
#' single-population case @eq-ne-meta reduces to $2N/(V_W + 1)$, which with
#' $V_W = S_W^2/2$ [@caballero2002, p. 296] is $N_e = 4N/(2 + S_W^2)$, the
#' classical form for variable family size; @falconer1996 is the textbook
#' statement usually cited for it, not read for this chapter, and the chapter
#' number is not verified. Harvesting the
#' same number of seeds from every plant of an open-pollinated population
#' equalises only the maternal contribution; with a maternal variance of 0 and a
#' Poisson paternal variance of 1, $S_W^2 = 1$ and $N_e = 4N/3$, a gain of
#' `r fmt(ne_gain[["seed_only"]], 3)` over Poisson contributions, not
#' `r fmt(ne_gain[["both"]], 0)`.
#' 
#' ::: {.callout-tip}
#' ## In one random-mating population, equal contributions of both parents double $N_e$
#' 
#' In a single random-mating population, under controlled pollination, equal
#' numbers of seeds from every plant as female and as male parent, and the same
#' number of plants from every family, double the effective size ($V_W = 0$
#' against $V_W = 1$). Equal seed numbers from open-pollinated plants alone give a
#' factor of 4/3. Neither needs genotyping. In a subdivided population the same
#' intervention also changes $F_{ST}$, so the factor 2 of @eq-ne-meta, which holds
#' $F_{ST}$ fixed, is not what it delivers there; and for pools of inbred or
#' doubled-haploid lines @eq-ne-meta does not apply as written.
#' :::
#' 
#' Equalising contributions is an intervention in germplasm
#' management. The opposite -- bulk harvest from a plot, which in practice samples
#' the most productive plants disproportionately -- inflates $V_W$ and collapses
#' $N_e$.
#' 
#' ## The honest caveats {#sec-ct-caveats}
#' 
#' A breeder should take these seriously.
#' 
#' Criteria based on within-population variation **favour the largest
#' populations**, which are often the commercial and least endangered ones
#' [@toro2005, §3e]. A $\bar f$ criterion can push a genebank toward abundant elite
#' material -- the opposite of the conservation objective. Beyond that:
#' 
#' - Neutral markers do not measure adaptive value, disease resistance, stress
#'   adaptation or cultural value. A fixed accession may carry the only resistance
#'   allele to an emerging rust.
#' - **Allelic richness** (which @caballero2002 [p. 297] call allelic diversity) is,
#'   they write, more sensitive to bottlenecks than average heterozygosity, and so
#'   "a better criterion to ascertain past fluctuations in the population size".
#'   For management they then lean the other way: the effective number of alleles
#'   is, by definition, the inverse of mean coancestry, so minimising mean
#'   coancestry maximises it, and "it is expected" that maximising gene diversity
#'   leads to maximum allelic richness in long-term programmes, which makes it
#'   "appropriate as a general guide for conservation" [@caballero2002, p. 297;
#'   the definition also in @toro2005, §2]. Two limits are this book's, not the
#'   authors': an effective number of alleles is not a count of distinct alleles,
#'   and gene diversity weights an allele at frequency $p$ by $2p(1-p)$ per locus,
#'   so the loss of a rare allele barely moves it in the short term.
#'   @toro2005 [§2] report that some authors consider allelic richness the most
#'   relevant parameter in conservation programmes, because the limit of selection
#'   response is set by the initial number of alleles. These are the reasons
#'   allelic richness is carried into the recommendation of @sec-choosing as a
#'   validation metric. In the cached redundancy analysis of
#'   @sec-choosing-redundancy (an external result, not regenerable here) it keeps
#'   part of its rank variation after a quadratic fit on the group coancestry
#'   $\theta_S$, and so do between-pool coancestry, the two nearest-entry distances
#'   E-NE and A-NE (@eq-catalogue-ene-ane) and the number of lines used, by
#'   comparable fractions (@tbl-redundancy-residual). It is one of several metrics
#'   only partly determined by $\theta_S$, not an axis independent of it.
#' - Weighting between-group variation more heavily than within-group variation
#'   is a choice of weight: @caballero2002 [p. 298] report a fivefold weight on
#'   between-breed variation in another study, call it arbitrary, and propose
#'   heuristic solutions case by case; for a population kept subdivided for
#'   sanitary, genetic or cultural reasons they recommend additional constraints
#'   such as minimum contributions of each breed. @toro2005 [§3e] propose the
#'   weighting $\lambda(1 - \tilde f) + \bar D$ itself (this $\lambda$ is their
#'   within-subpopulation weight, not the penalty $\lambda$ of @sec-ct-oc), and their Table 5 combines
#'   $\lambda = 2$ with a minimum contribution of 0.02 for each of five Iberian pig
#'   strains.
#' 
#' **Rule of thumb** (this book's judgement, not a derivation): use $\bar f$,
#' through the optimal contributions of @sec-ct-oc, to decide *proportions*; never
#' use $\bar f$ alone to decide *discard*. $\bar f$ says nothing directly about
#' regeneration effort, and the one optimisation shown here gives the near-fixed
#' accession weight zero.
#' 
#' ## A correction published by the authors
#' 
#' @toro2005 [Table 4, footnote a] republish the pig-breed reanalysis of
#' @caballero2002 and mark one entry (breed DESH, Schwäbisch-Hällisches, Germany) as correcting a mistake in the
#' 2002 paper. Any value from that reanalysis should be read from the 2005 table;
#' the 0.67 % of FRBA quoted in @sec-ct-removal is the same in the 2002 paper
#' (Table 5, column 3) and in the 2005 table. The same review restates the
#' effective-size result of @eq-ne-meta: equalising contributions within
#' subpopulations doubles $N_e$ at the same $F_{ST}$ [@toro2005, §5a;
#' @caballero2002, Eq. 14], with the limits stated under @eq-ne-meta.
#' 
#' ## Sources read for this chapter
#' 
#' The full text of
#' @caballero2002 was read: the matrix of Table 2a, $\tilde s$, $\tilde f$, $\bar f$,
#' $\bar D$, the $F$ statistics and the $GD$ components of Table 2b, the removal
#' analysis and the contributions of Table 3, Eq. 6, 7, 8 and 14, and the pig-breed
#' Table 5 were checked against the chapter. The values typed from the paper agree
#' with it; the values recomputed from its $\mathbf f$ reproduce Table 3 except the
#' differences listed under @tbl-ct-loss, in the totals of column 4 and in the
#' within and between parts of columns 3 and 4. The 2005 review was first consulted in
#' excerpts (its section headings, Table 4 and the passages cited); the passages
#' cited here (§2, §3a, §3d, §3e, §5a, Tables 4 and 5) were then checked against
#' its full text in review. Not read for this
#' chapter, and therefore reported only as the secondary sources above attribute
#' them: @wright1969, @cockerham1969, @cockerham1967, @nei1973 beyond its
#' abstract, @lindgren1997, @falconer1996, and @meuwissen1997 beyond its abstract.
#' 
#' ## What manages this quantity, and where {#sec-keystone}
#' 
#' This chapter is the book's keystone, and it is easy to read it as a
#' self-contained treatment of @caballero2002. The partition it derives
#' (@eq-gd-partition) is not
#' background: it is the object the chapters cited in @tbl-keystone operate on,
#' though not every later chapter uses it. Stated once, so
#' those chapters can refer back rather than re-introduce it
#' (@tbl-keystone):
#' 
#' | Term | What it is | Where this book treats it |
#' |------|----------------|------------------------------------|
#' | $GD_{WI}$ | diversity within individuals, $1 - \tilde s = \tilde H_o/2$ | exactly zero with inbred parents (@sec-hp-popgen, @sec-catalogue); the hybrid-level $GD_{WI\text{-}hyb}$, half the mean heterozygosity of the selected hybrids, lies outside the partition of the lines and is what carries signal |
#' | $GD_{BI}$ | between individuals, within pool | eroded by drift (@sec-ct-species); within-pool diversity also falls in the simulated cycles of @sec-cycles, where drift and selection act together and are not separated; with inbred parents the budget $\alpha_{\max}$ on the loss $\alpha$ (@sec-ocs) bounds a loss of $GD_T = 1 - \theta_S = GD_{BI} + GD_{BS}$, not of $GD_{BI}$ alone |
#' | $GD_{BS}$ | between pools | monitored, not minimised as a symptom of drift, and not a target either. With inbred parents $GD_T + GD_{BS} = 1 - \theta_{AB}$ for any set of hybrids, and over the complete A $\times$ B factorial that sum is the mean F1 heterozygosity (@eq-het-wi-hyb); with flat dominance ($d_k \equiv 1$) $GD_{BS}$ is also the divergence term of expected heterosis (@eq-het-split, @tbl-het-partition-identity). The heterozygosity depends on $\theta_{AB}$ alone, which holding $GD_{BS}$ neither secures nor is needed for (end of @sec-keystone) |
#' 
#' : The three terms of the gene-diversity partition (@eq-gd-partition), what each measures, and where this book treats each. $\tilde s$, $\tilde H_o$: within-pool means of self-coancestry and observed heterozygosity; $\theta_S$: mean coancestry of the selected hybrids (the set $S$); $\theta_{AB}$: mean coancestry between the pool-A and pool-B line slots of $S$ (@sec-ct-species); $\alpha$: the loss of gene diversity of $S$ against random selection of the same size (@sec-hp-cycle), held under the budget $\alpha_{\max}$. {#tbl-keystone}
#' 
#' For a set of hybrids the partition is taken over their parent lines. The
#' "individuals" of @eq-gd-partition are then the parent-line slots of the hybrids
#' (one line of pool A and one of pool B per hybrid), the two pools are the
#' subpopulations, and the weights are the usage weights of the lines, equal across
#' the two pools by construction (@eq-hp-gd and the identity $F_{(ab)} = f^L_{ab}$
#' of @sec-hp-inbreeding; `gd_partition()` implements it). Within a pool the
#' weights are the usage of each line, which is unequal in a random sample of
#' hybrids (the chunk of @tbl-keystone-check asserts it for both pools of its sample): a line used twice counts
#' twice, so the individuals are the `r n_h` line slots of each pool, not the lines of
#' the pool nor the distinct lines that fill the slots. $GD_{WI}$ (lines) and $GD_{WI\text{-}hyb}$ (hybrids) are the
#' same expression, $1 - \tilde s$, over different individuals, so
#' $GD_{WI\text{-}hyb}$ is not a term of the lines' partition. The statements of the first
#' row, and the identity $GD_T = 1 - \theta_S = GD_{BI} + GD_{BS}$ of the second,
#' are checked on `r n_h` random hybrids of the book's simulated pools with
#' `gd_partition()` (@tbl-keystone-check):
#' 
## -----------------------------------------------------------------------------
#| include: false
cap_keystone <- sprintf("Gene-diversity partition of %d random hybrids of the book's simulated pools (`gd_partition()`, one draw, seed %d, %d + %d lines, %d markers). $GD_{WI\\text{-}hyb}$: within individuals, hybrids; $GD_T$, $GD_{WI}$ (parent lines; zero for inbred parents), $GD_{BI}$, $GD_{BS}$: the components of @eq-gd-partition; $F_{ST}$: @eq-f-stats. Dimensionless.",
                        n_h, seed_h, book_cfg[["n_pool_A"]], book_cfg[["n_pool_B"]], book_cfg[["m"]])

#' 
## -----------------------------------------------------------------------------
#| label: tbl-keystone-check
#| tbl-cap: !expr cap_keystone
set.seed(seed_h)
idx_h <- sample(ctx[["N"]], n_h)
gp    <- gd_partition(idx_h, ctx)
tp_h  <- theta_pools(idx_h, ctx)
theta_S <- mean(ctx[["f"]][idx_h, idx_h])
H_hyb <- mean(rowMeans(ctx[["X"]][idx_h, , drop = FALSE] == 0.5))
use_A <- tabulate(ctx[["ped"]][["a"]][idx_h], nbins = ctx[["n_lines"]])
use_B <- tabulate(ctx[["ped"]][["b"]][idx_h], nbins = ctx[["n_lines"]])
stopifnot(identical(idx_h, idx_f),                    # the draw of `fst-two-forms`
          length(unique(use_A[use_A > 0])) > 1,        # usage of the lines drawn is
          length(unique(use_B[use_B > 0])) > 1,        #   unequal, in both pools
          abs(gp[["GD_WI"]]) < 1e-12,                 # inbred parents
          all.equal(gp[["GD_WI_hyb"]], H_hyb / 2, tolerance = 1e-12),  # half the F1 heterozygosity
          all.equal(1 - theta_S, gp[["GD_T"]], tolerance = 1e-12),
          all.equal(gp[["GD_T"]], gp[["GD_BI"]] + gp[["GD_BS"]], tolerance = 1e-12),
          # equal pool weights: f-bar = (f-tilde + theta_AB)/2, so GD_T + GD_BS = 1 - theta_AB
          all.equal(gp[["GD_T"]] + gp[["GD_BS"]], 1 - tp_h[["theta_AB"]], tolerance = 1e-12),
          # ... which twice GD_WI_hyb equals over the complete factorial (ctx holds
          # every A x B cross), not over this sample
          !isTRUE(all.equal(2 * gp[["GD_WI_hyb"]], 1 - tp_h[["theta_AB"]])),
          ctx[["N"]] == sum(inA) * sum(!inA),
          all.equal(2 * gd_partition(seq_len(ctx[["N"]]), ctx)[["GD_WI_hyb"]],
                    1 - theta_pools(seq_len(ctx[["N"]]), ctx)[["theta_AB"]], tolerance = 1e-12))
kt <- fmt(gp)
kt_lab <- c(GD_WI_hyb = "$GD_{WI\\text{-}hyb}$", GD_T = "$GD_T$", GD_WI = "$GD_{WI}$",
            GD_BI = "$GD_{BI}$", GD_BS = "$GD_{BS}$", F_ST = "$F_{ST}$")
knitr::kable(data.frame(Quantity = unname(kt_lab[names(kt)]), Value = unname(kt)),
             row.names = FALSE, align = "lr")

#' 
#' In this draw the `r n_h` slots of pool A are filled by
#' `r sum(use_A > 0)` distinct lines and those of
#' pool B by `r sum(use_B > 0)`, of
#' `r sum(inA)` lines in each pool. The selected set's $GD_T$,
#' `r f4(gp[["GD_T"]])`, is $GD_{BI}$ = `r f4(gp[["GD_BI"]])` between lines
#' within a pool plus $GD_{BS}$ = `r f4(gp[["GD_BS"]])` between the pools, so
#' a share $F_{ST}$ = `r f3(gp[["F_ST"]])` of it lies between the pools, and
#' $GD_{WI}$ is zero. $GD_{WI\text{-}hyb}$ = `r f4(gp[["GD_WI_hyb"]])` is not a
#' fourth term of that sum: it is computed over the `r n_h` hybrids, as half their mean
#' heterozygosity. Twice it, `r f4(2 * gp[["GD_WI_hyb"]])`, is close to
#' $GD_T + GD_{BS} = 1 - \theta_{AB}$ = `r f4(1 - tp_h[["theta_AB"]])` but not
#' equal to it: the two coincide over the complete factorial (@eq-het-wi-hyb), and
#' `r n_h` random crosses are not one. These are the magnitudes of one draw at the
#' teaching scale, not properties of the pools.
#' 
#' Three consequences follow, and each is a chapter.
#' 
#' **A single pool-wide statistic cannot express "conserve within, monitor between".**
#' That is why @sec-catalogue reports the partition rather than only $GD_T$, and why
#' @sec-stages makes stage S1 (conserving the heterotic groups, @tbl-hp-stages) a
#' separate monitoring stage instead of folding pool
#' conservation into the hybrid-selection constraint.
#' 
#' **The between term is not a bonus to be maximised.** With equal pool weights,
#' which every set of hybrids has, $\bar f = (\tilde f + \theta_{AB})/2$, so
#' $GD_T + GD_{BS} = 1 + \tilde f - 2\bar f = 1 - \theta_{AB}$ exactly. Over the
#' complete factorial with inbred parents that sum is the mean F1 heterozygosity,
#' per locus $2\bar p\bar q + y^2/2$ with $y = p_A - p_B$ as in @sec-ct-fstats
#' (@eq-het-split): averaged over loci, $2\bar p \bar q$ is the "shared" term, which is $GD_T$, and
#' $y^2/2$ the divergence term, which is $GD_{BS}$. That heterozygosity therefore
#' depends on the between-pool coancestry alone. Under any change that leaves
#' $\mathbb{E}[\theta_{AB}]$ unchanged, every unit of $GD_{BS}$ gained is paid
#' for, in expectation and unit for unit, by $GD_T$, and pushing the pools apart
#' buys no heterozygosity. Two such changes are drift in two closed pools
#' (@sec-ct-species: $GD_{BS}$ rises by $\Delta/2$, $GD_T$ falls by $\Delta/2$)
#' and neutral redraws of both pools from the same ancestral frequencies
#' (Balding-Nichols draws, @sec-heterosis-flat, @eq-het-bn-halves), since
#' $\mathbb{E}[\theta_{AB}]$ does not move under either. Under both,
#' $GD_{WS} = GD_T - GD_{BS}$ falls by twice what $GD_{BS}$ gains. Conversely, at
#' constant $GD_{BS}$ a fall of $GD_T$ lowers the heterozygosity. Holding
#' $GD_{BS}$ is thus neither necessary nor sufficient for holding it. Reading
#' $GD_{BS}$ as the divergence term of heterosis needs flat dominance as well. The
#' neutral invariance does not: under either process the expected F1 heterozygosity
#' is unchanged locus by locus, so expected heterosis over the inbred mid-parent is
#' unchanged for any dominance effects that do not depend on the frequencies, flat or
#' not (@sec-heterosis-flat). It need not hold where the divergence is associated
#' with the dominance effects, which is not neutral divergence
#' (@sec-heterosis-alignment). The partition
#' tells you where diversity *is*, not which direction to move it.
#' 
#' **The within term is the one with a future.** $GD_{BI}$ is the raw material of
#' next cycle's response. What @sec-response derives is narrower and concerns genic
#' variance, not response: for an additive trait (no dominance, no epistasis), over
#' the complete A $\times$ B factorial of inbred parent lines, genic variance is a
#' sum over loci of the within-pool part of gene diversity, weighted by squared
#' effect, while $GD_T$ also carries the between-pool term that genic variance does
#' not contain. Gene diversity is therefore a proxy for genic variance only through
#' its within-pool part. The mean of that part over all markers is $GD_{WS}$, here
#' equal to $GD_{BI}$. With the effects held fixed, it is sufficient, though not
#' necessary, for genic variance to move in proportion to $GD_{WS}$ that at every
#' time point compared the mean of that part over the trait loci is in a constant
#' ratio to $GD_{WS}$, and that its covariance with squared effect across the trait
#' loci is zero or also in a constant ratio to $GD_{WS}$; this condition is not
#' tested (@sec-response-genic). The proxy is also blind to disequilibrium;
#' @sec-limits measures, against a random-selection control, the covariance between
#' loci that selection builds.
