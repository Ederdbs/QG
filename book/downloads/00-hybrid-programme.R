#' # The hybrid breeding programme, and the population genetics it rests on {#sec-hybrid-programme}
#' 
# 00-hybrid-programme -- standalone script of the chapter 00-hybrid-programme.qmd
# Book: https://ederdbs.github.io/QG/00-hybrid-programme.html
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

#' 
#' The preface states the optimisation problem. This chapter states what that
#' problem is a part of. Its first half follows a hybrid programme through one
#' cycle, names the four stages that @sec-stages measures, and marks where in
#' that cycle diversity can be lost. Its second half gives the population genetics the
#' later chapters assume: allele frequency, Hardy-Weinberg proportions, gene
#' diversity, identity by descent and in state, coancestry, the inbreeding
#' coefficient and its namesakes, drift and effective size. Each is defined here,
#' with the identity that later chapters lean on checked numerically. Derivations
#' stay in the chapters that use them; this one points to them.
#' 
#' @sec-era-programme declares assumptions A1--A8 for the numbers of that chapter.
#' This chapter describes the kind of programme they refer to, and its examples use
#' them, restated here because they are used before that section is reached:
#' 
#' - the species is allogamous and the product an F1: two heterotic pools, A and B,
#'   whose single crosses are the product (A1);
#' - parent lines fully inbred, by doubled-haploid (DH) induction or by selfing to
#'   fixation (A2);
#' - germplasm recycled only within its own pool, only information crossing the
#'   pool boundary (A3);
#' - cycles discrete, with constant pool sizes and no overlap of generations (A4);
#' - markers biallelic, coded $0/0.5/1$ as the within-individual
#'   frequency $x_{ik}$ of the reference allele, as in @eq-x-freq; whether they are
#'   neutral depends on the simulator and on what selects on them,
#'   and they are in linkage equilibrium within pool in the founding draw, because
#'   `simulate_lines()` draws each locus independently, not after lines recycled
#'   under A3 come to share ancestors (A5);
#' - the frequency base frozen at the founding cycle (A6);
#' - no dominance in any diversity metric (A7);
#' - the teaching scale of `_common.R` (A8).
#' 
#' Neutrality holds in the diversity examples of this chapter because nothing in
#' them selects on a trait. It is not a property of the book's data in general. The
#' combining-ability example of @sec-hp-cycle gives every marker a dominance
#' effect, so there the marker set is the set of quantitative trait loci; and the
#' traits of `simulate_data()` have effects at every marker (@sec-simulating-crosses), so wherever the book selects
#' on that index, the markers its metrics read are themselves under selection.
#' 
#' The live examples on the book's simulated lines and hybrids run at the teaching
#' scale: `r book_cfg[["n_pool_A"]]` + `r book_cfg[["n_pool_B"]]` lines,
#' `r book_cfg[["m"]]` markers, every A $\times$ B single cross formed, pool frequencies drawn by
#' the Balding-Nichols model of @sec-simulating-crosses. The two Monte Carlo checks
#' of @eq-hp-ibs-ibd and @eq-hp-drift do not use these data and state their own
#' parameters.
#' 
## -----------------------------------------------------------------------------
#| label: hp-data
ctx  <- simulate_data(book_cfg)                 # hybrids: X, f; lines: fL
GL   <- simulate_lines(book_cfg) / 2            # the same lines, coded 0/1
pool <- ctx[["pool"]]
fL   <- ctx[["fL"]]
# exact identities: the tolerance is the rounding of a sum over m markers
tol_id <- 2 * ctx[["m"]] * .Machine$double.eps
stopifnot(isTRUE(all.equal(fL, molecular_coancestry(GL), tolerance = tol_id)))
# verification echo: the text reports these values; not a results table
c(lines_A = sum(pool == "A"), lines_B = sum(pool == "B"),
  hybrids = ctx[["N"]], markers = ctx[["m"]])

#' 
#' ## The programme, end to end {#sec-hp-cycle}
#' 
#' **Heterotic pools.** A hybrid programme maintains two (sometimes more) sets of
#' lines, the heterotic pools or groups, and makes its product by crossing a line of
#' one pool with a line of the other. Lines are not crossed within a pool to make a
#' product; within a pool they are crossed only to make new lines. The pools are
#' kept apart because the value of an A $\times$ B single cross depends on the
#' complementarity of the two parents. In the model of this book -- additive and
#' dominance effects within each locus, no epistasis between loci
#' (@eq-het-genotypic-value) -- allele-frequency divergence between the pools can
#' raise the expected **heterosis** (the value of the F1 minus the mean of its two
#' parents, @eq-het-value) only through loci with dominance. Under neutral
#' divergence it does not raise it in expectation: what the between-pool term gains,
#' the term shared by the pools loses (@sec-heterosis). Whether a given divergence
#' buys heterosis depends on how it is aligned with the dominance effects
#' (@sec-heterosis-alignment). How lines come to be
#' assigned to a pool is itself an unsettled empirical question
#' (@sec-plant-literature); this book takes the assignment as given.
#' 
#' **Inbred parent lines.** The parents are homozygous lines. Selfing from a
#' non-inbred plant ($F^{(0)} = 0$) raises the inbreeding coefficient (defined in
#' @sec-hp-inbreeding) after $t$
#' generations of selfing as $1 - F^{(t)} = (1/2)^t$, because each generation of
#' selfing halves the probability that the two alleles at a locus are not identical
#' by descent (@sec-hp-ibd) [@falconer1996, ch. 5]; after six generations
#' $F^{(6)} = `r fmt(1 - 0.5^6, 4)`$. The superscript counts generations of the
#' mating system under discussion, here selfings, not filial generations: the filial
#' generation F$_{t+1}$ has inbreeding coefficient
#' $F^{(t)}$. A doubled haploid reaches $F = 1$ in one step: it
#' is a single gamete with its chromosome set doubled, so it has no heterozygous
#' locus. Selfing reaches $F = 1$ only in the limit: a line taken through six
#' selfings from a plant heterozygous at 100 unlinked loci has probability
#' $(1 - (1/2)^6)^{100} = `r fmt((1 - 0.5^6)^100, 3)`$ of carrying no heterozygous
#' locus. A2 idealises both routes as delivering lines with no heterozygous locus,
#' and that idealisation carries much of the algebra of the book ($GD_{WI} = 0$ and
#' $F_{(ab)} = f^L_{ab}$, @sec-hp-popgen); for selfed lines it holds only approximately.
#' 
#' **The product: the F1 single cross.** Because both parents are homozygous, the
#' genotype of the F1 between lines $a$ and $b$ is determined without sampling: at
#' each locus it carries one allele from each parent, and it is heterozygous exactly
#' where the two parents differ (@eq-hybrid-dosage). Seed of the same single cross
#' produced in two seasons is genetically the same hybrid. The commercial product
#' carries heterozygosity; neither parent does.
#' 
#' **Testing in cross, and combining ability.** A line is not worth what it yields
#' on its own; it is worth what its hybrids yield. Lines are therefore evaluated in
#' cross with lines of the opposite pool -- either against one or a few fixed
#' **testers** (a testcross, @sec-mating-tester) or in a sparse factorial among the
#' candidates of both pools (@sec-mating-sparse). The cross means are read through
#' the partition into general and specific combining ability defined by
#' @sprague1942, written as a linear model for a factorial between two sets of
#' lines (the North Carolina Design II[^hp-design2]),
#' 
#' $$
#' \bar y_{ij} = \mu + g^A_i + g^B_j + s_{ij} + \bar e_{ij},
#' $$ {#eq-hp-gca-sca}
#' 
#' with $\bar y_{ij}$ the mean of hybrid $i \times j$ over its plots, $\mu$ the mean
#' of the reference set of crosses, $g^A_i$ the general combining ability (GCA) of
#' pool-A line $i$ (what it carries into every cross it enters), $g^B_j$ that of
#' pool-B line $j$, $s_{ij}$ the specific combining ability (SCA) of the pair (what
#' depends on which two lines met), and $\bar e_{ij}$ the plot error of the mean.
#' @eq-hp-gca-sca is the model of @sec-mating-estimation, where its estimation is
#' treated.
#' 
#' [^hp-design2]: The design is attributed here to @comstock1948, and the
#'     notation $g$, $s$ to @griffing1956; neither paper was read for this book, so
#'     both attributions are unverified and nothing else is taken from them.
#' 
#' Both effects are defined **relative to a reference set of crosses**, and so
#' against a set of testers from the opposite pool. Every combining-ability
#' statement of this chapter rests on the genetic model of @eq-het-genotypic-value:
#' additive and dominance effects within each locus, no epistasis between loci. The
#' F1 of pool-A line $i$ and pool-B line $j$, with 0/1 genotypes $u_{ik}$ and
#' $v_{jk}$ at locus $k$, has genotypic value
#' $\sum_k [a_k(u_{ik} + v_{jk} - 1) + d_k(u_{ik} + v_{jk} - 2u_{ik}v_{jk})]$: on a
#' scale with its origin at the midpoint of the two homozygotes, these are worth
#' $\pm a_k$ (the additive effect) and the heterozygote $d_k$ (the dominance
#' effect). In a complete factorial of a set of pool-A lines against a set of
#' pool-B testers, @sec-mating-estimation writes the GCA of line $i$ as
#' $\sum_k [a_k + d_k(1 - 2\bar v_k)]\,\delta u_{ik}$ (@eq-mating-gca), with
#' $\delta u_{ik} = u_{ik} - \bar u_k$, $\bar u_k$ the mean of $u_{ik}$ over the
#' pool-A lines of the factorial, and $\bar v_k$ the frequency of the reference
#' allele among the **testers** -- the pool-B lines in the factorial, not pool B as
#' a population. @sec-heterosis-gca-sca derives the dominance part
#' $\sum_k d_k(1 - 2\bar v_k)\,\delta u_{ik}$, an average effect of substitution
#' evaluated at the testers' frequencies, for testers that are all the lines of
#' pool B, where $\bar v_k$ is the $p_{Bk}$ of @sec-hp-popgen. Under this model,
#' without dominance ($d_k \equiv 0$) the GCA of a line is the same against every
#' tester set; with dominance it moves with the $\bar v_k$. The first statement
#' needs the absence of epistasis: a term $\zeta\,u_{ik}v_{jl}$ coupling loci $k \neq l$
#' has row effect $\zeta\,\delta u_{ik}\,\bar v_l$, which depends on the testers even
#' with every $d_k = 0$. The chunk takes the
#' dominance part alone, on the book data with every marker treated as a dominance
#' locus and a gamma-distributed $d_k$ (the draw @sec-heterosis uses; an
#' illustrative assumption, not an estimate), and computes the GCA of the same
#' `r sum(pool == "A")` pool-A lines against two disjoint halves of pool B, each
#' half with its own $\bar v_k$.
#' 
## -----------------------------------------------------------------------------
#| label: hp-gca-tester
U <- GL[pool == "A", , drop = FALSE]; V <- GL[pool == "B", , drop = FALSE]
set.seed(4)
d <- rgamma(ncol(GL), 2, 4)                      # dominance effects, d_k > 0
half <- seq_len(nrow(V)) <= nrow(V) / 2
g1 <- heterosis_gca_sca(U, V[half, , drop = FALSE],  d)[["gca_A"]]
g2 <- heterosis_gca_sca(U, V[!half, , drop = FALSE], d)[["gca_A"]]
# GCA is the row effect of the complete factorial against those testers
V1 <- V[half, , drop = FALSE]
H1 <- outer(drop(U %*% d), drop(V1 %*% d), "+") - 2 * U %*% (d * t(V1))
row_eff <- rowMeans(H1) - mean(H1)
gca_err <- max(abs(g1 - row_eff))                # printed; the check is relative
stopifnot(isTRUE(all.equal(g1, row_eff, tolerance = tol_id)))
gca_cor  <- cor(g1, g2)
top5_shr <- length(intersect(order(-g1)[seq_len(5)], order(-g2)[seq_len(5)]))
# verification echo: the text reports these values; not a results table
c(correlation = gca_cor, top5_shared = top5_shr)

#' 
#' Result. Against the first half of pool B (`r sum(half)` lines; the second has
#' `r sum(!half)`) the GCA equals the row effect of the factorial to within
#' `r fmt_sci(gca_err)`; the correlation between the dominance parts of
#' the GCA computed against the two halves is `r fmt(gca_cor, 3)`, and
#' `r top5_shr` of the five best lines are the same. Interpretation. Under
#' dominance, the same line, with the same genotype, has a different general
#' combining ability against a different tester set: GCA is then a property of a
#' line against a tester pool, not of the line alone; with $d_k \equiv 0$, and no
#' epistasis, it would not depend on the testers. The size of the disagreement here belongs to the
#' dominance part alone ($a_k \equiv 0$), one dominance draw, one seed and testers
#' of `r sum(half)` and `r sum(!half)` lines, and is not a general estimate. The additive part
#' $g^{\text{add}}_i = \sum_k a_k\,\delta u_{ik}$ is the same against both halves. With additive
#' effects independent of the dominance effects, and the two dominance parts of
#' similar variance (s.d. `r sprintf("%.2f", sd(g1))` and
#' `r sprintf("%.2f", sd(g2))` here), it tends over draws of the $a_k$ to raise the
#' correlation. On a single draw it can lower it. Write $g^{(1)}_i$, $g^{(2)}_i$ for
#' the dominance parts against the two halves and take every variance and covariance
#' over the `r nrow(U)` lines, with $\sigma^2_r = \mathrm{var}\,g^{(r)}$,
#' $\sigma_{12} = \mathrm{cov}(g^{(1)}, g^{(2)})$ and
#' $C_\pm = \mathrm{cov}(g^{\text{add}}, g^{(1)} \pm g^{(2)})$. Then
#' 
#' $$
#' \mathrm{cor}\big(g^{\text{add}} + g^{(1)}, g^{\text{add}} + g^{(2)}\big) \;=\;
#' \frac{\sigma_{12} + \mathrm{var}\,g^{\text{add}} + C_+}
#'      {\sqrt{(\sigma^2_1 + \mathrm{var}\,g^{\text{add}} + C_+ + C_-)\,
#'             (\sigma^2_2 + \mathrm{var}\,g^{\text{add}} + C_+ - C_-)}} .
#' $$
#' 
#' With $\sigma_1 = \sigma_2$, a non-zero $C_-$ shrinks the denominator and
#' raises the correlation; with $C_- = 0$ the correlation falls below
#' $\mathrm{cor}(g^{(1)}, g^{(2)})$ exactly when $\mathrm{var}\,g^{\text{add}} + C_+ < 0$,
#' that is, when the realised additive part covaries negatively enough with the sum
#' of the two dominance parts. Nothing makes $C_+$ non-negative on a finite set
#' of lines, so the correlation shown is not a lower bound for the case with
#' additive effects.
#' 
#' **The four stages.** @sec-stages divides a cycle of the programme into four
#' stages and measures diversity at each. The names, listed in @tbl-hp-stages, are
#' the ones @sec-stages uses; the chapters of the last column treat the stages, and
#' not all of them use the names. They are not the package's stage 1 and stage 2
#' (@sec-simulating-crosses), which are steps of the data flow, nor the trial stages
#' of @sec-sparse, which are steps of field testing.
#' 
#' | Stage | Activity | Where the book treats it |
#' |:--|:---------|:------------|
#' | **S1** | conserving the heterotic groups (pool level) | @sec-subdivided, @sec-stages |
#' | **S2** | choosing parents and crosses for DH induction | @sec-sizing, @sec-mating, @sec-stages |
#' | **S3** | selecting lines per se | @sec-stages |
#' | **S4** | hybrid mining: selecting single crosses | @sec-collapse, @sec-ocs, @sec-combinatorial, @sec-advanced, @sec-genomic-prediction |
#' 
#' : The four stages of a cycle of a hybrid programme, the activity at each, and the chapters of this book that treat it. {#tbl-hp-stages}
#' 
#' The selection problem stated in the preface -- choose $n_{sel}$ of $N$ candidate
#' hybrids under a diversity budget $\alpha_{\max}$ -- is S4. Testing in cross
#' (@eq-hp-gca-sca) and genomic prediction (@sec-genomic-prediction) supply the
#' predicted values that S4 selects on; which crosses are grown and where is the
#' subject of the Mating and testing design part.
#' 
#' The four stages do not exhaust the cycle. S3 comes before testing in cross: it
#' reduces the DH lines to those that enter crosses, on what a line shows per se,
#' and the value of a line that survives it is then read in cross (@eq-hp-gca-sca).
#' Testing in cross, between S3 and S4, and recycling, after S4, are not stages.
#' 
#' **Recycling.** The lines that prove themselves in cross are intercrossed
#' **within their own pool** to start the next cycle, and new DH lines are derived
#' from those within-pool crosses. Selection information crosses the pool boundary;
#' germplasm does not. A DH derived from an A $\times$ B hybrid would carry both
#' pools' alleles and erode their divergence, which pays in heterosis where it
#' falls on loci with dominance (assumption A3 of @sec-era-programme;
#' @sec-heterosis).
#' 
#' On inbred lines this is the scheme @kadoumi2025 describe as tester-based, or
#' modified, reciprocal recurrent selection: each group of inbreds is the source
#' material for selection within it and provides testers for hybrid selection in
#' the other. They trace it to @hull1945 and cite @comstock1949, with three later
#' papers, for its outcome: a distinct heterotic structure and increased
#' differentiation between the groups.[^hp-comstock1949]
#' 
#' [^hp-comstock1949]: @comstock1949 is cited here for its title and existence
#'     only; what it states was not checked for this book.
#' 
#' @fig-hp-cycle draws one cycle under one recycling rule, and the link from S4 to
#' the next cycle depends on that rule: the parents of the selected hybrids found
#' the next pools, each in proportion to its use in them. Under that rule the choice
#' made at S4 under $\alpha_{\max}$ acts on within-pool diversity in the next cycle.
#' It is the rule of `run_cycles()` in @sec-cycles, which implements the loop in
#' reduced form: recycling is driven by line usage in the selected hybrids
#' (`line_weights()`, `next_pool()`), but there are no trials and no S3, and the
#' index is known without error (its assumptions C7 and C8). It is not the only
#' rule. The recycling this section describes, on lines that prove themselves in cross, and
#' the tester-based scheme recycle on testcross merit, and so does the AlphaSimR
#' loop of @sec-alphasimr, which recombines the lines with the best mean testcross
#' phenotype and forms the commercial hybrids only from the last cycle's elites.
#' Under such a rule no S4 choice founds a later pool, and the budget
#' $\alpha_{\max}$ at S4 bounds the diversity of the hybrid set alone.
#' 
## -----------------------------------------------------------------------------
#| label: fig-hp-cycle
#| fig-cap: "One cycle of a two-pool hybrid programme, under the recycling rule of `run_cycles()` (@sec-cycles), in which the parents of the selected hybrids found the next pools. Blue: pool A; amber: pool B; grey: the two steps that act on A $\\times$ B crosses, testing in cross (not one of the four stages) and S4. S1--S4 are the stages of @sec-stages. Solid arrows carry lines forward within a cycle; dashed arrows leave S4 and return the parent lines of the selected hybrids to their own pool for the next cycle, so only selection information crosses the pool boundary. Red triangles mark the steps that sample or select, at which diversity can be lost: within a pool at S2, S3 and recycling; at S4 in the selected hybrid set and, through line usage, in the next cycle's pools. A schematic, not a simulation output."
#| fig-alt: "Flow diagram. Pool A and pool B each pass from inbred lines (S1) through within-pool crosses and DH derivation (S2) and per-se line selection (S3) into a shared box of A x B crosses in trials, then to hybrid mining (S4), which outputs the commercial F1. Dashed arrows from the hybrid-mining box return to each pool separately. Red triangles mark S2, S3, S4 and the two recycling paths; S1 and the trial box carry none."
#| fig-width: 6.5
#| fig-height: 4.4
op <- par(mar = c(0, 0, 0, 0)); plot.new(); plot.window(c(0, 100), c(0, 64))
box_ <- function(x, y, w, h, lab, col) {
  rect(x, y, x + w, y + h, col = adjustcolor(col, 0.18), border = col)
  text(x + w / 2, y + h / 2, lab, cex = 0.62, col = book_pal[["ink"]])
}
arr  <- function(x0, y0, x1, y1, ...) arrows(x0, y0, x1, y1, length = 0.06, lwd = 1.4, ...)
loss <- function(x, y) points(x, y, pch = 25, cex = 0.9,
                              bg = book_pal[["loss"]], col = book_pal[["loss"]])
for (g in c("A", "B")) {
  y  <- if (g == "A") 44 else 8
  cl <- book_pal[[g]]
  box_(1,  y, 17, 12, paste0("S1\npool ", g, "\ninbred lines"), cl)
  box_(23, y, 19, 12, paste0("S2\ncrosses within ", g, "\nto DH lines"), cl)
  box_(47, y, 15, 12, "S3\nlines\nper se", cl)
  arr(18, y + 6, 23, y + 6, col = cl); arr(42, y + 6, 47, y + 6, col = cl)
  arr(62, y + 6, 67, if (g == "A") 36 else 28, col = cl)
  loss(32.5, y + 13.8); loss(54.5, y + 13.8)
}
box_(67, 24, 13, 16, "A \u00d7 B crosses\nin trials:\ntestcross or\nfactorial\n(GCA, SCA)",
     book_pal[["mid"]])
box_(85, 24, 14, 16, "S4\nhybrid\nmining:\nselect single\ncrosses", book_pal[["mid"]])
arr(80, 32, 85, 32, col = book_pal[["mid"]]); loss(92, 41.8)
arr(90, 24, 90, 22, col = book_pal[["ink"]])
text(90, 20.5, "commercial F1", cex = 0.62, font = 2)
# recycling leaves S4, within pool only
# dashed shafts; the heads are drawn solid, since arrows() dashes the head too
segments(c(98, 98, 9.5), c(40, 61, 61), c(98, 9.5, 9.5), c(61, 61, 57.2),
         lty = 2, lwd = 1.4, col = book_pal[["A"]])
arr(9.5, 57.2, 9.5, 56, col = book_pal[["A"]])
segments(c(98, 98, 9.5), c(24, 3, 3), c(98, 9.5, 9.5), c(3, 3, 6.8),
         lty = 2, lwd = 1.4, col = book_pal[["B"]])
arr(9.5, 6.8, 9.5, 8, col = book_pal[["B"]])
text(41, 62.6, "recycle selected A lines within pool A (next cycle)", cex = 0.58,
     col = book_pal[["A"]])
text(41, 1.2, "recycle selected B lines within pool B (next cycle)", cex = 0.58,
     col = book_pal[["B"]])
loss(80, 61); loss(80, 3)
par(op)

#' 
#' **Where diversity can be lost.** At every step marked in @fig-hp-cycle the set
#' passed on is a part of the set received or descends from it, so without mutation
#' the number of alleles can stay the same or fall, never rise. Gene diversity
#' behaves differently. The worked case is S4, where the set received is the $N$
#' candidate hybrids, not a heterotic pool, and the set passed on is a subset of
#' $n_{sel}$ of them. A subset drawn *at
#' random* has an expected group coancestry $\theta_S$ (the mean of all pairwise
#' coancestries in the set, diagonal included; defined in @sec-hp-popgen) larger
#' than that of the candidate set by $(1/n_{sel} - 1/N)(\bar f_d - \bar f_o)$, with
#' $\bar f_d$ the candidate set's mean self-coancestry and $\bar f_o$ its mean
#' coancestry between distinct members, so its expected gene diversity
#' $GD_S = 1 - \theta_S$ (@eq-hp-gd) is lower by the same amount (@sec-baseline). A
#' subset *selected* on some criterion carries no such guarantee, and one selected
#' for diversity can exceed the candidate set. @tbl-catalogue-bias checks the
#' formula by Monte Carlo; the chunk draws random subsets only as the reference
#' against which a selected subset is read, here the diversity-only greedy
#' `sel_greedy(w = 0)`, on the book's hybrids.
#' 
## -----------------------------------------------------------------------------
#| label: hp-subset-gd
n_sub   <- 20
gd_cand <- gene_diversity(seq_len(ctx[["N"]]), ctx)   # the candidate set
fd <- mean(diag(ctx[["f"]])); fo <- mean(ctx[["f"]][upper.tri(ctx[["f"]])])
set.seed(5)
gd_rnd  <- replicate(200, gene_diversity(sample.int(ctx[["N"]], n_sub), ctx))
S_div   <- sel_greedy(ctx, n_sub, w = 0)
gd_div  <- gene_diversity(S_div, ctx)
sub_gd  <- c(candidates = gd_cand, random_mean = mean(gd_rnd),
             random_se = sd(gd_rnd) / sqrt(length(gd_rnd)),
             random_expected = gd_cand - (1 / n_sub - 1 / ctx[["N"]]) * (fd - fo),
             random_max = max(gd_rnd), diversity_greedy = gd_div)
stopifnot(abs(sub_gd[["random_mean"]] - sub_gd[["random_expected"]]) <
            3 * sub_gd[["random_se"]],
          sub_gd[["diversity_greedy"]] > sub_gd[["candidates"]])
# verification echo: the text reports these values; not a results table
fmt(sub_gd, 4)

#' 
#' Result. The `r ctx[["N"]]` hybrids have $GD$ = `r sprintf("%.4f", sub_gd[["candidates"]])`;
#' `r length(gd_rnd)` random subsets of `r n_sub` average `r sprintf("%.4f", sub_gd[["random_mean"]])`
#' (s.e. `r sprintf("%.5f", sub_gd[["random_se"]])`, expected
#' `r sprintf("%.4f", sub_gd[["random_expected"]])`), the largest of them
#' `r sprintf("%.4f", sub_gd[["random_max"]])`; the `r n_sub` hybrids chosen for diversity
#' alone have `r sprintf("%.4f", sub_gd[["diversity_greedy"]])`, above the full candidate set.
#' Interpretation. At S4 a loss of gene diversity in the merged hybrid set is
#' guaranteed only in expectation and only for sampling; selection can move a
#' subset either way, and the comparison that isolates what selection did is
#' against random subsets of the same size, not against the candidate set. That is why the
#' diversity loss $\alpha = (GD_{\text{ref}} - GD_S)/GD_{\text{ref}}$, the quantity
#' the budget $\alpha_{\max}$ bounds, is measured against $GD_{\text{ref}}$, the
#' mean gene diversity of random subsets of the same size (@sec-baseline). The
#' subset algebra holds for any finite set, so also for the lines of one pool at S3,
#' but not at S2, where each line is a new gamete; within-pool diversity is not
#' measured in this chunk. The
#' numbers belong to one pair of pools, one subset size and one seed.
#' 
#' At S2 a few crosses are chosen among
#' all within-pool pairs and each DH line is one gamete of its cross; at S3 lines
#' are selected on what they show per se; at S4 hybrids are selected on predicted
#' merit, with or without the budget $\alpha_{\max}$; at recycling the next cycle is
#' founded by the few lines that won in cross. @sec-stages re-analyses the loss
#' ledger of an external simulation study, cached in the repository; the code that
#' produced it is not in the repository, so its numbers cannot be regenerated here.
#' The ledger covers S2, S3 and S4, not recycling, and measures each stage's
#' proportional loss against that stage's own same-size baseline, so the stage
#' losses are not parts of one end-to-end loss and their shares are shares of a sum
#' of re-based losses that do not add (@sec-stages-ledger). In that ledger, which
#' stage carries the largest share depends on how the crosses are chosen at S2:
#' under cross selection on the usefulness criterion alone it is S2, and with a
#' diversity term added the three stages carry similar shares.
#' 
#' Between the pools the movement under drift (@sec-hp-drift) is the opposite. Under drift alone in
#' two closed pools of equal weight, between-pool coancestry is unchanged in
#' expectation while within-pool coancestry rises, so between-pool divergence rises
#' while within-pool diversity falls (@sec-subdivided). That argument does not cover
#' selection, and this chapter gives none for a selection target common to both
#' pools, which is what `run_cycles()` applies. There the rise in divergence is a
#' simulation result: the between-pool term of the gene diversity of the selected
#' hybrids, taken over their parent lines weighted by use ($GD_{BS}$, defined in
#' @sec-hp-popgen), is higher at the last cycle than at cycle 0 in every run of
#' @sec-cycles, though not in every cycle of every run, with drift and selection
#' acting together, so neither is isolated.
#' 
#' Genotyped germplasm gives a less simple picture. Over forty years of a private
#' European dent maize programme, @kadoumi2025 report the Weir and Cockerham
#' fixation index between Stiff Stalk (SS) and Non-Stiff Stalk (NSS) lines, as
#' computed by PLINK, rising from 0.178 to 0.223. That estimator is not the
#' $F_{ST} = GD_{BS}/GD_T$ of @sec-hp-inbreeding, and its values are not read on that
#' scale. Over the same period the mean
#' between-group Hamming distance fell slightly, from 0.430 to 0.420 ($-2.33$ %).
#' Between inbred parents that distance is the heterozygosity of their hybrid on the
#' markers used, the $H_o$ of @sec-hp-popgen, so the quantity nearest the product
#' did not rise with the fixation index. The within-group decline is concentrated in NSS
#' (expected heterozygosity $H_e$, @sec-hp-popgen, from 0.371 to 0.279). SS $H_e$
#' was 0.278 in the earliest era and 0.281 in the latest, and between 0.272 and 0.290
#' over the five eras, although the share of SS markers with minor allele frequency
#' below 0.05 reached 22.3 % of markers in the latest era. The authors give that rise
#' as "20.76 %" without saying whether it is relative (a start near 18.5 %) or in
#' percentage points (a start near 1.5 %). These start values
#' are those of the earliest era, and before the genomic-selection era the
#' genotyped lines are only the inbreds that still contributed to the modern
#' programme: a survivor sample, whose diversity the authors say may differ
#' substantially from that of the germplasm of those eras, by an amount and in a
#' direction they call uncertain. The authors attribute the main
#' germplasm-wide loss to the merging and homogenisation of the Iodent and Lancaster
#' groups into NSS, so NSS was not a closed pool over that period, and say they can
#' only speculate that selection caused the rise in divergence. @vanheerwaarden2012
#' report increasing separation of breeding pools across the history of North
#' American maize lines, and attribute little of the genome-wide pattern to
#' selection. Neither study establishes drift in closed pools, alone or with
#' selection, as the cause of the divergence it reports. @sec-plant-literature
#' reads @kadoumi2025 among the plant literature. A single pool-wide statistic sees the sum of the within-pool
#' and between-pool terms, which is why the book partitions it.
#' 
#' ## The population genetics the book assumes {#sec-hp-popgen}
#' 
#' Shared symbols follow @sec-notation; those local to this chapter are defined
#' where they appear. $p_k$ is the frequency of the reference allele at
#' marker $k$ in a stated set of individuals, $q_k = 1 - p_k$; $p_{Ak}$, $p_{Bk}$
#' are the frequencies among the lines of pool A and pool B, $\bar p_k$ the
#' frequency in a set $S$ computed as the mean of its members' $x_{ik}$ (@eq-x-freq),
#' and $p_{0,k}$ the frozen base frequency of the founding candidate set.
#' 
#' ### Allele frequency and Hardy-Weinberg proportions
#' 
#' For a set of $n$ individuals with within-individual frequencies $x_{ik}$, the
#' allele frequency at marker $k$ is $\bar p_k = n^{-1}\sum_i x_{ik}$: every
#' individual contributes equally, and a homozygous line contributes one allele
#' identity counted twice. In a large population with random union of gametes and
#' no selection, migration or mutation, one generation of random mating sets the
#' genotype frequencies to $p^2$, $2pq$ and $q^2$, the Hardy-Weinberg proportions
#' [@falconer1996, ch. 1]. Neither of the two sets a hybrid programme measures is,
#' in general, in those proportions. A pool of inbred lines has genotype frequencies
#' $p$, $0$, $q$. A set of A $\times$ B single crosses pairs every allele from pool A
#' with one from pool B, never with another from A; in the complete factorial its
#' heterozygosity at marker $k$ is $p_{Ak}q_{Bk} + p_{Bk}q_{Ak}$, which exceeds the
#' Hardy-Weinberg value $2\bar p_k\bar q_k$, with $\bar p_k = (p_{Ak} + p_{Bk})/2$,
#' by $(p_{Ak} - p_{Bk})^2/2$, so it departs from the proportions at every marker
#' whose frequency differs between the pools and at no other. Hardy-Weinberg is used in this book as a
#' reference, the heterozygosity a set *would* have under random union of its
#' gametes, not as a description of any set in it.
#' 
#' ### Gene diversity, expected and observed heterozygosity
#' 
#' The expected heterozygosity of a set is that Hardy-Weinberg reference, averaged
#' over loci, and with $\theta_S$ the group coancestry of set $S$ (the mean of the
#' coancestry submatrix, diagonal included; defined in @sec-hp-ibd) it is exactly gene
#' diversity:
#' 
#' $$
#' GD_S \;=\; 1 - \theta_S \;=\; \frac{1}{m}\sum_{k=1}^{m} 2\,\bar p_k \bar q_k \;=\; H_e .
#' $$ {#eq-hp-gd}
#' 
#' $m$ is the number of markers and $\bar p_k$ the frequency in $S$. $H_e$ is Nei's
#' gene diversity [@nei1973] in its plug-in form, without the small-sample
#' correction, on the base of the set's own frequencies; @sec-identity derives the
#' identity. For a set spanning the two pools, $GD_S$ is the total of the partition
#' of @caballero2002 and is written $GD_T$:
#' $GD_T = GD_{WI} + GD_{BI} + GD_{BS}$ (@eq-gd-partition), the three terms being
#' diversity within individuals, between individuals within a pool, and between
#' pools. For a set of hybrids the partition is taken over their parent lines, each
#' weighted by its use, so with inbred parents $GD_{WI} = 0$. Observed heterozygosity
#' $H_o$ is the fraction of heterozygous loci
#' actually present, averaged over the individuals of the set. The two coincide in
#' expectation only under Hardy-Weinberg proportions, and the hybrid programme
#' violates them in both directions:
#' 
## -----------------------------------------------------------------------------
#| label: hp-heterozygosity
pA <- colMeans(GL[pool == "A", , drop = FALSE])
all_h <- seq_len(ctx[["N"]])
gp    <- gd_partition(all_h, ctx)
td    <- theta_decompose(GL, pool, fL)                # every line once: equal weights
Ns    <- c(all = status_number(all_h, ctx), S_div = status_number(S_div, ctx))
het <- c(Ho_lines  = mean(GL == 0.5),
         He_pool_A = mean(2 * pA * (1 - pA)),
         Ho_hybrid = mean(ctx[["X"]] == 0.5),
         He_hybrid = he_nei(all_h, ctx),
         GD_hybrid = gene_diversity(all_h, ctx))
stopifnot(het[["Ho_lines"]] == 0,   # coding guard: GL is 0/1 by construction (A2)
          isTRUE(all.equal(het[["He_pool_A"]],
                           1 - mean(fL[pool == "A", pool == "A", drop = FALSE]),
                           tolerance = tol_id)),
          isTRUE(all.equal(het[["GD_hybrid"]], het[["He_hybrid"]], tolerance = tol_id)),
          isTRUE(all.equal(gene_diversity(S_div, ctx), he_nei(S_div, ctx),   # a proper subset
                           tolerance = tol_id)),
          isTRUE(all.equal(het[["He_hybrid"]], gp[["GD_T"]], tolerance = tol_id)),
          isTRUE(all.equal(het[["Ho_hybrid"]], gp[["GD_T"]] + gp[["GD_BS"]],
                           tolerance = tol_id)),
          abs(gp[["GD_WI"]]) < tol_id,                # inbred parents
          isTRUE(all.equal(gp[["GD_T"]], gp[["GD_WI"]] + gp[["GD_BI"]] + gp[["GD_BS"]],
                           tolerance = tol_id)),      # @eq-gd-partition
          # F_ST = GD_BS / GD_T is Nei's G_ST of the lines; equal pool weights give
          # F_ST^btw / F_ST = 2 - F_ST^btw (@eq-stages-fst-ratio)
          isTRUE(all.equal(gp[["F_ST"]], td[["Gst_Nei"]], tolerance = tol_id)),
          isTRUE(all.equal(td[["Fst_Wright"]] / td[["Gst_Nei"]], 2 - td[["Fst_Wright"]],
                           tolerance = tol_id)),
          # N_s = 1 / (2 theta_S) lies in [1/2, 1] on molecular f
          all(Ns >= 0.5 & Ns <= 1))
# verification echo: the text reports these values; not a results table
fmt(het, 4)

#' 
#' Result. The lines are heterozygous at no locus, by construction (A2: they are
#' coded 0/1; the assertion guards the coding, it measures nothing), while pool A's expected
#' heterozygosity is `r fmt(het[["He_pool_A"]], 3)`, equal to one minus pool A's
#' group coancestry. Over all `r ctx[["N"]]` hybrids, $1 - \theta_S$ equals $H_e$
#' (@eq-hp-gd), and the observed heterozygosity `r fmt(het[["Ho_hybrid"]], 3)`
#' exceeds the expected `r fmt(het[["He_hybrid"]], 3)` by exactly
#' $GD_{BS}$ = `r fmt(gp[["GD_BS"]], 4)`, the between-pool term of the partition of
#' @sec-subdivided. Interpretation. In inbred lines observed heterozygosity is a
#' purity check and carries no information on diversity; in the hybrids it exceeds
#' the Hardy-Weinberg reference by the divergence between the pools. That excess
#' is the identity $H_o = GD_T + GD_{BS}$, derived as @eq-het-wi-hyb in
#' @sec-heterosis-hybrid-identity (@sec-heterosis-identity gives the per-locus expectation, @eq-het-split), which
#' holds for the complete factorial; the decomposition is exact, the magnitudes are
#' those of one simulated pool pair.
#' 
#' ### Identity by descent, identity in state, coancestry {#sec-hp-ibd}
#' 
#' Two alleles are **identical by descent** (IBD) if both are copies of one allele
#' in a defined base population; they are **identical in state** (IBS) if they are
#' the same allele, whatever their origin. IBD is defined only relative to a base:
#' change the base and the probabilities change. Markers observe state, not
#' descent.
#' 
#' The **coancestry** of individuals $i$ and $j$ is the probability that
#' an allele drawn at random from $i$ and one drawn at random from $j$, at the same
#' locus, are IBD [@malecot1948]. Computed from a pedigree it is $A_{ij}/2$, half
#' the pedigree relationship, relative to the pedigree's base; the inbreeding
#' coefficient of a progeny of $i \times j$ equals the coancestry of its parents
#' [@falconer1996, ch. 5]. Replacing IBD by IBS gives the molecular coancestry
#' $f_{ij}$ of @eq-f-molecular, whose matrix $\mathbf{f}$ the coancestry-based
#' metrics of the book are computed on [@caballero2002]; frequency-based metrics
#' such as $F_{drift}$ are not. The two are related. Let the alleles that are not IBD be
#' independent draws from the frequencies $p_{b,k}$, $q_{b,k} = 1 - p_{b,k}$ of the
#' pedigree's base (no mutation, neutral loci), which need not be the frozen
#' $p_{0,k}$. Then two
#' alleles are IBS either because they are IBD or, failing that, by chance, and in
#' expectation over Mendelian sampling and loci
#' 
#' $$
#' \mathbb{E}[f_{ij}] \;=\; \frac{A_{ij}}{2} \;+\; \Big(1 - \frac{A_{ij}}{2}\Big)\,
#' \frac{1}{m}\sum_{k=1}^{m}\big(p_{b,k}^2 + q_{b,k}^2\big),
#' $$ {#eq-hp-ibs-ibd}
#' 
#' the same correction, for alleles alike in state in the founders, that
#' @eding2001 make to estimate kinship from marker similarity.[^hp-eding] The chunk
#' checks @eq-hp-ibs-ibd on full sibs ($A_{ij}/2 = 1/4$) and on unrelated
#' individuals ($A_{ij} = 0$): each replicate draws two parents in Hardy-Weinberg
#' proportions from a base with uniform $p_{b,k}$, breeds two full sibs from them,
#' and uses the two parents themselves as the unrelated pair, at unlinked loci.
#' 
#' [^hp-eding]: What @eding2001 correct for is taken from their abstract; their
#'     full text was not read for this book, so that their estimator has exactly the
#'     form of @eq-hp-ibs-ibd is unverified. The equation is derived in the text and
#'     checked by the chunk, not taken from them.
#' 
## -----------------------------------------------------------------------------
#| label: hp-ibs-ibd
m_ibs <- 2000; n_pair <- 200; pb_lim <- c(0.05, 0.95)
set.seed(21)
p_b <- runif(m_ibs, pb_lim[1], pb_lim[2])               # base frequencies p_{b,k}
ibs_base <- mean(p_b^2 + (1 - p_b)^2)
dip <- function() (rbinom(m_ibs, 1, p_b) + rbinom(m_ibs, 1, p_b)) / 2   # 0/0.5/1
gam <- function(g) ifelse(g == 0.5, rbinom(m_ibs, 1, 0.5), g)        # one gamete
f_fs <- f_un <- numeric(n_pair)
for (r in seq_len(n_pair)) {
  mo <- dip(); fa <- dip()
  o1 <- (gam(mo) + gam(fa)) / 2; o2 <- (gam(mo) + gam(fa)) / 2
  f_fs[r] <- molecular_coancestry(rbind(o1, o2))[1, 2]
  f_un[r] <- molecular_coancestry(rbind(mo, fa))[1, 2]
}
ibs <- c(full_sib = mean(f_fs), full_sib_se = sd(f_fs) / sqrt(n_pair),
         full_sib_expected = 1/4 + 3/4 * ibs_base,
         unrelated = mean(f_un), unrelated_se = sd(f_un) / sqrt(n_pair),
         unrelated_expected = ibs_base)
stopifnot(abs(ibs[["full_sib"]] - ibs[["full_sib_expected"]]) < 3 * ibs[["full_sib_se"]],
          abs(ibs[["unrelated"]] - ibs[["unrelated_expected"]]) < 3 * ibs[["unrelated_se"]])
# verification echo: the text reports these values; not a results table
fmt(ibs, 4)

#' 
#' Result. Over `r n_pair` replicates, `r m_ibs` loci and
#' $p_{b,k} \sim U(`r pb_lim[1]`, `r pb_lim[2]`)$, the mean molecular coancestry of
#' full sibs is
#' `r fmt(ibs[["full_sib"]], 4)` (s.e. `r sprintf("%.5f", ibs[["full_sib_se"]])`) against
#' `r fmt(ibs[["full_sib_expected"]], 4)` from @eq-hp-ibs-ibd, and that of
#' unrelated pairs `r fmt(ibs[["unrelated"]], 4)` against
#' `r fmt(ibs[["unrelated_expected"]], 4)`. Interpretation. Rearranged, @eq-hp-ibs-ibd
#' says that molecular coancestry is the floor
#' $m^{-1}\sum_k (p_{b,k}^2 + q_{b,k}^2)$ set by the base frequencies plus the
#' pedigree coancestry $A_{ij}/2$ scaled by one minus that floor, not plus the
#' pedigree coancestry itself. Full sibs are therefore expected to exceed unrelated
#' pairs by one quarter of one minus the floor,
#' `r fmt(ibs[["full_sib_expected"]] - ibs[["unrelated_expected"]], 4)`, not by
#' $1/4$, and unrelated individuals do not have $f_{ij} = 0$ but $f_{ij}$ near the
#' floor. That is why $\mathbf{f}$ is read as a
#' comparison between sets measured on the same markers, and why it is never
#' centred to make that floor vanish (@sec-why-not-g, @sec-f-molecular). The agreement is a Monte
#' Carlo one, under unlinked loci and a known base, from one seed.
#' 
#' The diagonal of $\mathbf{f}$ is the **self-coancestry** $s_i = f_{ii}$, the
#' probability that two alleles drawn with replacement from $i$ are identical in
#' state: $s_i = (1 + F_i)/2$, so $s_i$ is 1 for an inbred line and 0.5 for an
#' individual heterozygous at every marker (@sec-f-molecular), with $F_i$ the
#' *molecular* inbreeding coefficient of @sec-hp-inbreeding (the fraction of markers
#' at which $i$ is homozygous). The identity is a molecular one.
#' With the IBD $F_i$ in its place it fails: a non-inbred individual drawn in
#' Hardy-Weinberg proportions from the base of the Monte Carlo check of @eq-hp-ibs-ibd has IBD $F_i = 0$ but
#' expected $s_i = (1 + m^{-1}\sum_k(p_{b,k}^2 + q_{b,k}^2))/2 =
#' `r fmt((1 + ibs_base) / 2, 3)`$, not 0.5. **Group coancestry** $\theta_S$
#' is the mean of all $f_{ij}$ over pairs in $S$, the diagonal included
#' [@cockerham1967]; including the diagonal is what makes @eq-hp-gd exact.
#' 
#' ### The inbreeding coefficient, and the quantities that share its letter {#sec-hp-inbreeding}
#' 
#' The **inbreeding coefficient** $F_i$ of an individual is the probability that
#' its two alleles at a locus are IBD; @wright1922
#' introduced it as the correlation between uniting gametes. Its molecular
#' counterpart in this book, the **molecular** $F_i$, is the fraction of markers at
#' which $i$ is homozygous: identity in state, with no base population.
#' For a single cross the molecular $F_i$ is exactly the molecular coancestry of its
#' two parent lines, $F_{(ab)} = f^L_{ab}$, because two homozygous lines agree in
#' state exactly where their F1 is homozygous:
#' 
## -----------------------------------------------------------------------------
#| label: hp-f-hybrid
F_hyb <- rowMeans(ctx[["X"]] != 0.5)
ped   <- ctx[["ped"]]
lw    <- line_weights(S_div, ctx)
w     <- (lw[["A"]] + lw[["B"]]) / 2                # usage of each line in S_div
stopifnot(isTRUE(all.equal(F_hyb, fL[cbind(ped[["a"]], ped[["b"]])], tolerance = tol_id)),
          # s_i = (1 + F_i) / 2
          isTRUE(all.equal(diag(ctx[["f"]]), (1 + F_hyb) / 2, tolerance = tol_id)),
          # theta_S as a quadratic form in line usage
          isTRUE(all.equal(mean(ctx[["f"]][S_div, S_div, drop = FALSE]),
                           drop(crossprod(w, fL %*% w)), tolerance = tol_id)))
# verification echo: the text reports these values; not a results table
c(max_abs_diff = max(abs(F_hyb - fL[cbind(ped[["a"]], ped[["b"]])])))

#' 
#' Over all `r ctx[["N"]]` hybrids the largest deviation of $F_{(ab)}$ from
#' $f^L_{ab}$ is `r local({x <- max(abs(F_hyb - fL[cbind(ped[["a"]], ped[["b"]])])); if (x == 0) "exactly 0" else fmt_sci(x)})`.
#' The chunk also asserts $s_i = (1 + F_i)/2$ on every hybrid and, for the subset
#' `S_div`, $\theta_S = \mathbf w^\top\mathbf f^L\mathbf w$ (@eq-collapse-theta),
#' with $w_a$ the number of parental slots of $S$ that line $a$ fills divided by
#' $2n_{sel}$: the quadratic form in line usage of departure 3 of @sec-hp-not-animal.
#' 
#' With inbred parents, individual $F$ carries no management information: it is 1
#' for every line by construction (A2 of @sec-era-programme), and for a hybrid it
#' is a property of the pair of parents, already in $\mathbf{f}^L$. Other
#' quantities share the letter and are not the same thing:
#' 
#' - $F_{drift}$ (@sec-genomic-era) is a property of a set *against the frozen
#'   base*: the standardised squared change of allele frequencies from
#'   $p_{0,k}$, averaged over markers [@meuwissen2020]. It is never negative.
#'   $F_{hom}$, its homozygosity-lens companion, is one minus the mean, over the
#'   markers polymorphic in the same base, of the per-marker ratio
#'   $p_kq_k/(p_{0,k}q_{0,k})$ (@eq-era-fhom): a per-marker standardised loss of
#'   expected heterozygosity, not the ratio of the mean heterozygosities, and it
#'   can be negative. The book
#'   computes both on the merged frequencies of a hybrid set, a notional pool, so
#'   $F_{hom}$ reads the per-marker expected heterozygosities of that pool, not the
#'   heterozygosity $H_o$ of the product, and applies them to trajectories across
#'   cycles and to single selections alike.
#' - $F_{ST}$ is a property of a set of subpopulations *at one time*: here, as in
#'   @sec-subdivided, $GD_{BS}/GD_T$, the between-pool share of gene diversity
#'   [@caballero2002, Eq. 8]. @sec-stages writes that form $F_{ST}$ (Nei's $G_{ST}$, @nei1973)
#'   and separates from it $(\theta_w - \theta_{AB})/(1 - \theta_{AB})$, with $\theta_w$ and
#'   $\theta_{AB}$ the mean within-pool and between-pool coancestry, written
#'   $F^{\text{btw}}_{ST}$. The two are different quantities. For two pools of
#'   equal weight, which every set of A $\times$ B hybrids has, their ratio is
#'   exactly $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST} \in [1, 2]$
#'   (@eq-stages-fst-ratio), near 2 only at weak divergence, and a value of one is
#'   never read against the other.
#' - $F_{BN}$, `fst` in the code, is the Balding-Nichols parameter with which the
#'   simulations draw the two pools' frequencies [@balding1995]. It is a setting of
#'   the simulation, not a statistic computed on it, and @sec-notation shows that
#'   the two differ.
#' 
#' ### Drift and effective size {#sec-hp-drift}
#' 
#' In a finite population, the allele copies passed to the next generation are a
#' sample of those present, so allele frequencies change by chance alone. This is
#' **drift**. Let $n_{gam}$ be the number of allele copies sampled per generation,
#' drawn independently from the current frequencies, with discrete generations (A4)
#' and no selection, mutation or migration. Then $H_t$, defined with @eq-hp-drift, decays
#' geometrically in expectation,
#' 
#' $$
#' \mathbb{E}[H_t] \;=\; H_0\Big(1 - \frac{1}{n_{gam}}\Big)^{t},
#' \qquad \Delta F = \frac{1}{n_{gam}},
#' \qquad N_e = \frac{1}{2\Delta F},
#' $$ {#eq-hp-drift}
#' 
#' with $H_t = m^{-1}\sum_k 2 p_k q_k$ the Hardy-Weinberg heterozygosity (the $H_e$
#' of @eq-hp-gd) of the set at generation $t$, on that generation's frequencies and
#' so random under drift, $\mathbb{E}[\cdot]$ the expectation over replicate
#' histories, $\Delta F$ the fraction of it
#' lost per generation, and $N_e$ the **effective size**: the number
#' of individuals of an idealised random-mating diploid population, which passes
#' $n_{gam} = 2N_e$ copies, that would drift at the same rate
#' [@falconer1996, ch. 3--4]. In a random-mating population $\Delta F$ is the
#' per-generation rate of inbreeding,
#' $(\bar F^{(t)} - \bar F^{(t-1)})/(1 - \bar F^{(t-1)})$, with $\bar F^{(t)}$ the
#' mean inbreeding coefficient after $t$ generations of random mating. In a pool of DH lines that ratio
#' is $0/0$, because $F_i = 1$ for every line. There $\Delta F$ is a different
#' object, the rate of rise of the pool's group coancestry $\theta_t$,
#' $(\mathbb{E}[\theta_{t+1} \mid \theta_t] - \theta_t)/(1 - \theta_t)$, which by
#' @eq-hp-gd is the same fraction of $H_t$.
#' 
#' In a hybrid programme the sampling unit matters by a factor of two. A crossing
#' block of $n$ plants, each offspring formed from two parents drawn at random from
#' all $n$ with selfing allowed, passes $2n$ allele copies per locus ($N_e = n$);
#' excluding selfing slows the decay slightly, so without selfing $N_e = n$ is an
#' approximation. A pool re-derived as $n$ DH lines, each one gamete of a random
#' pair of parents, passes $n$, one per line ($N_e = n/2$), because a homozygous
#' line contributes a single allele identity (@sec-era-step4). The chunk
#' simulates the three schemes on individuals, from founders with $p = 0.5$ at every
#' unlinked locus: each generation one draw of parents serves all loci, and gametes
#' are formed from the parents' two haplotypes. The copy counts $2n$ and $n$ are not
#' supplied; they follow from who is crossed. Loci of one pedigree share its parents,
#' so the pedigree is the replicate and standard errors are taken across pedigrees.
#' Without selfing the two gametes of a plant come from distinct parents, so the
#' copies are not independent draws and @eq-hp-drift does not apply. The expected
#' value there comes from a coancestry recursion at $p = 0.5$. Write $c_t$ for the
#' correlation, on the scale $2\Pr(\text{IBS}) - 1$, between allele copies drawn
#' from two distinct plants of generation $t$; the two copies within a plant come
#' from distinct parents, so their correlation is $c_{t-1}$. An allele of each of
#' two plants traces to the same parent with probability $1/n$, and then to the
#' same copy with probability $1/2$, so
#' $c_{t+1} = (1 - 1/n)\,c_t + (1 + c_{t-1})/(2n)$ and
#' $\mathbb{E}[H_t]/H_0 = 1 - c_{t+1}$, starting from $c_0 = 0$ and $c_{-1} = -1$
#' (founders heterozygous at every locus).
#' 
## -----------------------------------------------------------------------------
#| label: hp-drift
n_ped <- 1000; m_dr <- 200; t_gen <- 10; n_plants <- 10   # n_plants even: p = 0.5 exactly
gamete <- function(h1, h2) {                   # one per row, loci unlinked
  from_h2 <- runif(length(h1)) < 0.5
  h1[from_h2] <- h2[from_h2]
  h1
}
retained <- function(scheme, n = n_plants) {   # H_t / H_0 of one pedigree
  dh <- scheme == "DH_pool"
  h1 <- matrix(if (dh) rep(0:1, length.out = n) else 0L, n, m_dr)
  h2 <- if (dh) h1 else 1L - h1                # block founders: heterozygous throughout
  for (t in seq_len(t_gen)) {
    a <- sample.int(n, n, replace = TRUE)
    b <- if (scheme == "block_selfing") sample.int(n, n, replace = TRUE)
         else (a + sample.int(n - 1, n, replace = TRUE) - 1) %% n + 1   # any but a
    if (dh) {                                  # a new line: one gamete of the F1 a x b
      h1 <- h2 <- gamete(h1[a, , drop = FALSE], h1[b, , drop = FALSE])
    } else {
      g_a <- gamete(h1[a, , drop = FALSE], h2[a, , drop = FALSE])
      h2  <- gamete(h1[b, , drop = FALSE], h2[b, , drop = FALSE])
      h1  <- g_a
    }
  }
  p <- colMeans(h1 + h2) / 2
  mean(2 * p * (1 - p)) / 0.5
}
pedigrees <- function(scheme) {
  vapply(seq_len(n_ped), function(r) retained(scheme), numeric(1))
}
# No selfing: the recursion of the text, c_{t+1} = (1 - 1/n) c_t + (1 + c_{t-1}) / (2n),
# from c_{-1} = -1, c_0 = 0. c_t holds (c_{t-1}, c_t); after t_gen + 1 steps
# c_t[2] = c_{t_gen + 1}, and E[H_t] / H_0 = 1 - c_{t+1}.
c_t <- c(-1, 0)
for (t in seq_len(t_gen + 1)) {
  c_t <- c(c_t[2], (1 - 1 / n_plants) * c_t[2] + (1 + c_t[1]) / (2 * n_plants))
}
set.seed(11); r_self   <- pedigrees("block_selfing")
set.seed(12); r_noself <- pedigrees("block_no_selfing")
set.seed(13); r_dh     <- pedigrees("DH_pool")
dr_row <- function(r, expected) {
  c(simulated = mean(r), se = sd(r) / sqrt(n_ped), expected = expected)
}
dr <- rbind(block_selfing    = dr_row(r_self, (1 - 1 / (2 * n_plants))^t_gen),
            block_no_selfing = dr_row(r_noself, 1 - c_t[2]),
            DH_pool          = dr_row(r_dh, (1 - 1 / n_plants)^t_gen))
stopifnot(all(abs(dr[, "simulated"] - dr[, "expected"]) < 3 * dr[, "se"]),
          dr["block_no_selfing", "simulated"] > dr["block_selfing", "simulated"])
# verification echo: the text reports these values; not a results table
round(dr, 4)

#' 
#' Result. Over `r format(n_ped, big.mark = ",")` pedigrees of `r m_dr` loci, after
#' `r t_gen` generations, a crossing block of `r n_plants` plants retains
#' `r sprintf("%.3f", dr["block_selfing", "simulated"])` of its heterozygosity
#' (expected `r sprintf("%.3f", dr["block_selfing", "expected"])`), the same block
#' without selfing `r sprintf("%.3f", dr["block_no_selfing", "simulated"])` (expected
#' `r sprintf("%.3f", dr["block_no_selfing", "expected"])`), and a pool of
#' `r n_plants` DH lines `r sprintf("%.3f", dr["DH_pool", "simulated"])` (expected
#' `r sprintf("%.3f", dr["DH_pool", "expected"])`), each within three standard errors.
#' Interpretation. Under neutrality the same number of parents drifts twice as fast
#' when the next generation is a set of DH lines, and excluding selfing moves the
#' block far less than that.
#' Selection is outside @eq-hp-drift, and this chapter does not measure what it does
#' to the rate. @sec-cycles fits rates across cycles, for selected arms against one
#' unselected neutral arm, and its $F_{drift}$ is taken on merged hybrid frequencies, a different
#' level from @eq-hp-drift, so those rates are not read against the values here;
#' @sec-era-step4 shows how to read $\Delta F$ off a trajectory.
#' $N_e$ is a size defined by a rate, $N_e = 1/(2\Delta F)$ in @eq-hp-drift, and
#' so projects drift forward. The status number $N_s = 1/(2\theta_S)$ of @sec-ns is
#' a static description of one set and does not project drift. On molecular
#' $\mathbf{f}$ it is not a head count either: at biallelic loci
#' $\theta_S = m^{-1}\sum_k(\bar p_k^2 + \bar q_k^2) \in [1/2, 1]$, so
#' $N_s \in [1/2, 1]$ whatever the size of the set, a monotone decreasing rescaling
#' of $\theta_S$.
#' 
#' ## Why the animal-breeding setting does not transfer directly {#sec-hp-not-animal}
#' 
#' The theory for managing diversity under selection that this book draws on --
#' optimal contributions [@meuwissen1997], the rate of inbreeding as the managed
#' quantity, the comparison of relationship matrices [@meuwissen2020] -- was
#' developed for a randomly mating
#' population of non-inbred individuals in which the selection candidate is an
#' individual. A hybrid programme departs from that in three ways, each stated in the
#' preface and each made precise elsewhere:
#' 
#' 1. **Parents are inbred.** Within-individual diversity of a parent is zero, so
#'    $GD_{WI} = 0$ exactly and individual $F$ is uninformative; the managed
#'    quantity is an allele frequency in a pool (@sec-subdivided, and A2 of
#'    @sec-era-programme).
#' 2. **The population is permanently subdivided, and the subdivision is part of
#'    the product.** Between-pool divergence $GD_{BS}$ is monitored, not
#'    minimised as a symptom of drift, and not a target either (@tbl-keystone);
#'    what it buys, and the conditions under which it buys nothing, are derived
#'    in @sec-heterosis.
#' 3. **Candidates are crosses of fixed lines.** The coancestry of a set of single
#'    crosses is a quadratic form in how often each parent line is used, so the
#'    hybrid-by-hybrid matrix is never needed (@sec-collapse).
#' 
#' @sec-plant-literature sets these differences against what the applied plant
#' literature does, and @sec-era-transposition lists which assumptions of the
#' simulation of @meuwissen2020 fail in a hybrid crop.
#' 
#' ## A reading map {#sec-hp-reading-map}
#' 
#' @tbl-hp-reading-map pairs each question the book answers with the part and the
#' chapters that answer it.
#' 
#' | Question | Part | Where |
#' |:-----------|:-----|:---------|
#' | How is diversity measured, and why on $\mathbf{f}$ and not $\mathbf{G}$? | Foundations | @sec-coancestry |
#' | How does diversity split within and between pools? | Foundations | @sec-subdivided |
#' | What does diversity buy in response to selection, and in heterosis? | Foundations | @sec-response, @sec-heterosis |
#' | How are candidate lines and pools generated, and how large must a segregating population be? | Simulation | @sec-simulating-crosses, @sec-sizing, @sec-backcross, @sec-alphasimr |
#' | Which metrics to compute, against which baseline, at which stage, and how is the index predicted? | Metrics and prediction | @sec-genomic-era, @sec-catalogue, @sec-choosing, @sec-stages, @sec-genomic-prediction |
#' | How does the diversity budget enter an optimiser, and which optimiser? | Optimisation | @sec-ocs, @sec-combinatorial, @sec-advanced |
#' | Which crosses to grow, and in which locations? | Mating and testing design | @sec-mating, @sec-sparse, @sec-joint |
#' | What does the literature establish, what does a whole programme spend across cycles (@sec-programme is an inbred-line scheme, outside A1; @sec-cycles the two-pool one), and how does one run end to end? | Evidence and practice | @sec-plant-literature, @sec-programme, @sec-cycles, @sec-limits, @sec-case-study |
#' 
#' : Reading map: the questions the book answers, the part of the book in which each is answered, and the chapters that answer it, in reading order. {#tbl-hp-reading-map}
#' 
#' The Preface tabulates the same order, one sentence per part.
#' @sec-notation collects the book's shared symbols and, where a function computes
#' one, that function.
