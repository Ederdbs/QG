#' # Heterosis, dominance, and what divergence buys {#sec-heterosis}
#' 
# 05b-heterosis-dominance -- standalone script of the chapter 05b-heterosis-dominance.qmd
# Book: https://ederdbs.github.io/QG/05b-heterosis-dominance.html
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
ctx  <- simulate_data(book_cfg)
L    <- simulate_lines(book_cfg)
pool <- rep(c("A", "B"), c(book_cfg$n_pool_A, book_cfg$n_pool_B))
P    <- pool_freqs(L / 2, pool)
pA   <- P["A", ]
pB   <- P["B", ]
nA   <- book_cfg$n_pool_A
U    <- L[seq_len(nA), ] / 2
V    <- L[nA + seq_len(book_cfg$n_pool_B), ] / 2
set.seed(4)
d    <- rgamma(ctx$m, 2, 4)
stopifnot(book_cfg$n_pool_A == 25, book_cfg$n_pool_B == 25,   # the captions
          book_cfg$m == 2000, ctx$N == 625,                    # quote these
          book_cfg$seed == 1, book_cfg$fst == 0.15)
anc  <- c(0.05, 0.95)      # ancestral p* range hard-coded in simulate_lines()
Ep   <- 2 * (mean(anc) * (1 - mean(anc)) - diff(anc)^2 / 12)   # E[2p*(1-p*)]
# Named vector -> two-column table (quantity, value). `sig = TRUE` formats each
# value to `digits` significant digits, so a residual of 1e-16 is not rounded to 0.
kv <- function(x, digits = 4, sig = FALSE) {
  data.frame(quantity = names(x),
             value = if (sig) unname(vapply(x, format, "", digits = digits)) else fmt(unname(x), digits))
}

#' 
#' 
#' @sec-response treats the additive side of the hybrid value and leaves the
#' dominance side to this chapter. The Preface and @sec-hybrid-programme tie
#' heterosis to the divergence between the heterotic pools; that divergence
#' ($GD_{BS}$, the between-pool component of gene diversity) is monitored, not
#' minimised as a symptom of drift, and not a target either (@tbl-keystone).
#' @sec-subdivided already states the sum identity
#' $GD_T + GD_{BS} = 1 - \theta_{AB}$ and the neutral trade between its two terms
#' (end of @sec-keystone; $GD_T$ and $\theta_{AB}$ are defined again in
#' @sec-heterosis-identity). @sec-catalogue will decompose diversity on that basis and
#' @sec-stages will build a monitoring panel around it. This chapter supplies the
#' dominance model behind those statements, with the per-locus derivation and the
#' conditions of each.
#' 
#' The chapters before this one announce what it supplies. @sec-hybrid-programme
#' introduces the dominance effects $d_k$ and the heterosis $H_i$ of @eq-het-value,
#' states the identity numerically and hands its derivation here
#' (@sec-heterosis-hybrid-identity; the per-locus expectation is in
#' @sec-heterosis-identity), together with the dominance part of the
#' combining-ability model of @eq-hp-gca-sca (@sec-heterosis-gca-sca);
#' @sec-coancestry reads $H_i$ over the markers at which two lines differ;
#' @sec-subdivided gives the partition the identity is stated in
#' (@tbl-keystone); and @sec-response states two facts about combining ability --
#' without dominance and without epistasis a line's general combining ability (GCA)
#' is the same against any
#' tester set; with dominance its dominance part is evaluated at the allele
#' frequencies among the testers, which are those of the other pool when the testers
#' are all its lines -- and refers the derivation, for that case, to
#' @sec-heterosis-gca-sca.
#' 
#' The derivation is short. With inbred parents, the complete $A \times B$
#' factorial and flat dominance, expected heterosis per locus over the mid-parent of
#' the two inbred lines is $GD_T + GD_{BS} = 1 - \theta_{AB}$ (@eq-het-theta-ab),
#' with $GD_T$ the total gene diversity. The identity fixes the sum: at a given
#' $GD_T$, a lower $GD_{BS}$ is a lower expected heterosis, one for one. On a
#' selected set of hybrids, which is where the $\alpha$ budget acts on $GD_T$
#' (@tbl-keystone), the same sum at usage-weighted frequencies is the expectation
#' under random re-pairing of the used lines, and the heterozygosity of the chosen
#' hybrids need not equal it (@sec-heterosis-hybrid-identity). The chapter then corrects one reading
#' of the identity, *push the pools apart and you will get more heterosis*. It is
#' put here as the natural reading; it is not attributed to any author and no source
#' is cited for it. Under neutral divergence the expected heterosis of an
#' $A \times B$ cross over its *inbred* mid-parent, which is its expected dominance
#' value, does not move, in expectation over the draw of the pools
#' (@eq-het-bn-total), and the sweep of @sec-heterosis-flat, one draw per row, is
#' consistent with it. The statement is tied to that comparator. The expected excess
#' of between-pool crosses over within-pool crosses (random pairs of lines of one
#' pool, drawn with replacement, averaged over the two pools), or over the
#' mid-parent of two random-mating pools, is $\sum_k d_k (p_{Ak} - p_{Bk})^2$
#' (@sec-heterosis-identity), and for $d_k > 0$ it does rise in expectation under
#' neutral divergence, because the comparator loses dominance value.
#' 
#' The chapter then goes one step past the mean. Expected heterosis is the average
#' over a pool pair; selection is among crosses, on cross performance, of which
#' heterosis is one part, so the next question is how heterosis is *distributed*
#' across the crosses of the factorial. That is where general and specific combining
#' ability (GCA, SCA) come from.
#' 
#' The derivations come first and @sec-heterosis-protocol turns them into eight
#' steps for a programme's own data, with the check and the failure mode of each one;
#' the steps are exercised here on simulated data only. Read that section first if
#' the question is what to run rather than why it holds.
#' 
#' The data come from `simulate_lines()` and `simulate_data()`, drawn with the
#' generator @sec-simulating-crosses builds (in the Simulation part that follows),
#' and the `fst` sweep of @sec-heterosis-flat redraws the pools from it;
#' `pool_complementarity()` supplies the three complementarity columns of the S1 panel
#' (`s1_monitor()`; S1 is defined in @tbl-hp-stages and the panel in @sec-stages).
#' The chapter's pool pair is that of `book_cfg` (pool seed `r book_cfg$seed`,
#' `fst` = `r book_cfg$fst`); the one-draw sweeps of @sec-heterosis-flat and
#' @sec-heterosis-relocation use pool seed 5.
#' 
#' ## Three premises {#sec-heterosis-premises}
#' 
#' Three premises carry everything below. They are stated here once, because every
#' result in the chapter uses all three and two of them are restrictive.
#' 
#' **Parents are fully inbred.** Every parent line is homozygous at every locus, so
#' an F1's marker row is the average of its two parents' rows and a locus is
#' heterozygous in the F1 exactly when the parents differ. This is what makes the
#' additive effects cancel from the mid-parent difference and what makes `GD_WI`
#' zero. Note that this is a property of the *programme*, not of the mating system:
#' the programme modelled here is that of an allogamous, maize-type crop with two
#' heterotic pools under reciprocal recurrent selection (a modelling choice; no source
#' for the heterotic-group system is cited in this chapter). Doubled-haploid (DH)
#' induction or selfing to fixation is what delivers homozygous parents from it. Nothing here transfers to a programme
#' crossing non-inbred parents (an inter-population cross, a synthetic, parents selfed once)
#' without re-derivation. @sec-heterosis-step1 measures the error, if the formulae
#' of this chapter are applied anyway, with parents at the random-mating heterozygosity of
#' their pool, one `fst` and one $d$, over replicate draws of the parents: there
#' the closed form is a multiple of the mid-parent gain. The factor depends on the
#' heterozygosity of the parents, approaching 1 as they approach fixation, and on
#' the divergence between the pools, which sets the size of the gain.
#' 
#' **The genotypic model is dominance within loci and additivity between them.**
#' There is no epistatic term anywhere below: the genotypic value is a sum over
#' loci, $H_i$ is a sum of per-locus indicators, and the combining-ability expansion
#' of @sec-heterosis-gca-sca is bilinear only because no term couples two loci.
#' @labroo2021 review epistasis alongside dominance as a proposed mechanism for
#' heterosis; this model excludes it, and no result below should be read as evidence
#' about it. What $d_k$ does absorb is every *within-locus* story, as @sec-heterosis-dk-meaning sets out.
#' 
#' **The marker panel is the set of dominance loci.** $d_k$ is indexed by the same
#' $k$ as the markers, so every locus carrying dominance is genotyped and the
#' frequency statistics are computed on exactly the loci that generate heterosis.
#' This is the strongest assumption of the three, and it is the one that carries the
#' distance results of @sec-heterosis-distance. A real panel tags causal loci
#' through linkage disequilibrium rather than containing them, which weakens every
#' statement below about markers predicting heterosis but does not change the
#' algebra, since the algebra is written over whatever set $k$ indexes. A related
#' choice: every number below that depends on $d$ (the correlation with marker
#' distance, the alignment factor, the SCA shares) uses one draw of $d_k$ from a gamma
#' distribution (shape 2, rate 4, seed 4), positive at every locus and the same at
#' every pool pair and scale, which is an illustrative assumption and not an
#' estimate. The chapter does not vary it; the algebra holds for any $d$, the
#' magnitudes do not.
#' 
#' ## The dominance model, minimally
#' 
#' ### The one-locus scale
#' 
#' The classical parameterisation puts the origin at the midpoint of the two
#' homozygotes: one homozygote is worth $+a$, the other $-a$, and the heterozygote
#' $d$. Under random mating at frequency $p$, with $q = 1 - p$, the population mean
#' is [@falconer1996, Ch. 7]
#' 
#' $$M = a\,(p - q) + 2pq\,d$$ {#eq-het-mean-one-locus}
#' 
#' The first term is the additive contribution, and the mid-parent of any cross
#' already carries it. The second is the dominance contribution. It is the only part
#' of $M$ that depends on how many heterozygotes there are, and therefore the only
#' part a cross can add over its own mid-parent.
#' 
#' ::: {.callout-note}
#' ## $a$ is a scale, not a quantity this chapter computes
#' 
#' The symbols in @eq-het-mean-one-locus are the textbook ones. This book's additive marker
#' effects are $\beta_k$ (estimated in @sec-genomic-prediction, later; for the
#' additive trait of @sec-response, $\mathrm{gv} = \sum_k \beta_k x_k$ with
#' $x_k \in \{0, 1/2, 1\}$, so without dominance $a_k = \beta_k/2$), and its $\alpha$ is the
#' diversity-loss statistic of @sec-catalogue, not the classical average effect of a
#' substitution. The per-locus $a_k$ reappears, never as a
#' result: in the genotypic-value model (@eq-het-genotypic-value) used to show that it cancels, in the
#' additive part of the GCA of the cross mean (@sec-heterosis-gca-sca) and of the two-way layout of
#' @sec-heterosis-protocol, and, written without the index, in the definition of overdominance as
#' $|d| > |a|$ and in the average effect of a substitution $a + d(q - p)$ (@sec-heterosis-gca-average).
#' No quantity this chapter reports depends on it.
#' :::
#' 
#' ### What $d_k$ is, and what it is not {#sec-heterosis-dk-meaning}
#' 
#' 
#' $d_k$ is the **dominance effect** at locus $k$: the *functional* dominance, the
#' departure of the heterozygote from the homozygote midpoint (the heterozygote value
#' on the $a$, $d$, $-a$ scale of @eq-het-mean-one-locus). It is a property of the
#' locus. It does not move when allele frequencies move. This chapter,
#' @sec-hybrid-programme, @sec-coancestry and @sec-subdivided call $d_k$ the dominance
#' effect; the phrase *dominance deviation* is kept for the object
#' that follows.
#' 
#' Fisher's *statistical* dominance deviation [@fisher1918; @falconer1996, Ch. 7]
#' is a different object: the residual left after projecting genotypic values onto
#' the best additive model **in a particular population**. It is a property of the population as much as of the
#' locus, and it changes when frequencies change.
#' 
#' Both appear in this chapter, and keeping them apart is the whole trick.
#' $d_k$ is the input. The specific combining ability of @sec-heterosis-gca-sca is
#' the statistical dominance deviation that a given $d_k$ *induces* over a given pair
#' of pools. One is a constant; the other is an answer that depends on where the
#' pools happen to sit.
#' 
#' The distinction also buys the model what generality it has, and marks where that
#' generality stops. Dominance, overdominance (a heterozygote outside both
#' homozygotes, $|d| > |a|$) and pseudo-overdominance (two dominant favourable
#' alleles in repulsion phase, too close for any marker to separate) are three
#' different biological stories, and @labroo2021 review the evidence for each. At
#' marker resolution they are the same arithmetic: a locus at which the F1 gains
#' something the mid-parent does not. A single $d_k$ absorbs all three, and nothing
#' below can distinguish them -- nor needs to. Epistasis is the fourth story on
#' @labroo2021's list and $d_k$ does not absorb it, because a single per-locus
#' number cannot represent a term that depends on two loci at once. That is the
#' second premise of @sec-heterosis-premises (dominance within loci, additivity between), and it is an exclusion rather than an approximation.
#' 
#' ### The mid-parent difference
#' 
#' Code a genotype by $x_k \in \{0, 0.5, 1\}$, the frequency of the reference allele
#' within the individual, and take the genotypic value to be the additive part plus
#' the dominance effect at every heterozygous locus:
#' 
#' $$G(\mathbf{x}) = \sum_k a_k\,(2x_k - 1) + \sum_k d_k\,\mathbb{1}\{x_k = 0.5\}$$ {#eq-het-genotypic-value}
#' 
#' The parents are fully inbred, so each is homozygous at every locus and the F1's
#' row is the average of its two parents' rows. The additive part is linear in
#' $\mathbf{x}$, so the two parents' additive values average exactly to the F1's own
#' and cancel from the mid-parent difference. What survives is the dominance
#' effect at the loci where the F1 is heterozygous:
#' 
#' $$H_i = \sum_k d_k \, \mathbb{1}\{x_{ik} = 0.5\}$$ {#eq-het-value}
#' 
#' The additive effects never appear. That is the result, not an omission, and it is
#' why `heterosis_value()` takes no additive-effect argument:
#' 
## -----------------------------------------------------------------------------
cat(deparse(heterosis_value), sep = "\n")

#' 
#' Against the literal oracle of @sec-verification, which loops over loci and
#' compares the two parents' genotypes one at a time, on 25 hybrids drawn at random
#' from the factorial (so that both pools' line indexing is exercised; @tbl-het-oracle-gap):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-oracle-gap
#| tbl-cap: "Largest absolute difference between `heterosis_value()` and the literal oracle `ref_heterosis()` over 25 hybrids drawn at random from the full factorial (seed 12), in the trait units of the $d_k$."
set.seed(12)                        # 25 random hybrids, not the first 25 rows
i25 <- sample(ctx$N, 25)
# ref_heterosis() takes the 0/2 line matrix L; the line-level functions of the
# package take 0/1 (see the protocol section)
oracle_gap <- max(abs(heterosis_value(ctx$X[i25, , drop = FALSE], d) -
                      ref_heterosis(L, ctx$ped[i25, ], d)))
stopifnot(oracle_gap < 1e-9)
kv(c(max_abs_difference = oracle_gap), sig = TRUE)


#' 
#' The cancellation is worth seeing directly. Draw additive effects at random, score
#' a real F1 and its two parents under $G(\mathbf{x})$, and subtract (@tbl-het-cancellation):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-cancellation
#| tbl-cap: "Mid-parent difference of one F1 (hybrid 7) scored under $G(\\mathbf{x})$ of @eq-het-genotypic-value with random additive effects $a_k$ (seed 9), beside its dominance value $H_i$ from `heterosis_value()` (@eq-het-value), in the trait units of the $d_k$."
set.seed(9)                         # the cancellation is exact for any a; seed it anyway
a   <- rnorm(ctx$m, 0, 0.2)
val <- function(x) sum(a * (2 * x - 1)) + sum(d * (x == 0.5))
i   <- 7
mid <- (val(L[ctx$ped$a[i], ] / 2) + val(L[ctx$ped$b[i], ] / 2)) / 2
stopifnot(isTRUE(all.equal(val(ctx$X[i, ]) - mid,
                           heterosis_value(ctx$X[i, , drop = FALSE], d))))
kv(c(mid_parent_difference = val(ctx$X[i, ]) - mid,
     heterosis_value       = heterosis_value(ctx$X[i, , drop = FALSE], d)), 6)

#' 
#' The additive effects entered the first number and cancelled out of it; they never
#' entered the second.
#' 
#' ## Expected heterosis over a pool pair
#' 
#' Write $p_{Ak}$ and $p_{Bk}$ for the reference-allele frequencies at locus $k$ in
#' the two pools, each computed over that pool's lines. A locus is heterozygous in
#' the F1 when the two gametes carry different alleles, which for a cross drawn at
#' random between the pools happens with probability $p_A(1 - p_B) + (1 - p_A)p_B$.
#' The expected heterosis over all $A \times B$ crosses therefore follows from the
#' pool frequencies alone:
#' 
#' $$\mathbb{E}[H] = \sum_k d_k \left[\, p_{A k} + p_{B k} - 2 p_{A k} p_{B k} \right]$$ {#eq-het-expected}
#' 
#' The candidate set here *is* the full factorial, every $A \times B$ pairing
#' exactly once, and the frequencies are the means of those same lines. The closed form is then the mean of the realised values as an identity rather than an
#' approximation, and the residual is at machine precision (@tbl-het-expected-identity):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-expected-identity
#| tbl-cap: "Absolute difference between the closed form `heterosis_expected()` (@eq-het-expected) and the mean of `heterosis_value()` over the 625 crosses of the full factorial, in the trait units of the $d_k$."
stopifnot(isTRUE(all.equal(heterosis_expected(pA, pB, d),
                           mean(heterosis_value(ctx$X, d)))))
kv(c(abs_difference = abs(heterosis_expected(pA, pB, d) - mean(heterosis_value(ctx$X, d)))),
   sig = TRUE)

#' 
#' That is a mean over $N =$ `r ctx$N` crosses, and a mean is not a ranking. Hold on
#' to the question of how the individual crosses are spread around it;
#' @sec-heterosis-gca-sca answers it exactly.
#' 
#' ## The identity {#sec-heterosis-identity}
#' 
#' Now split the bracket. Writing $\bar p = (p_A + p_B)/2$ and $y = p_A - p_B$, the
#' per-locus F1 heterozygosity separates exactly:
#' 
#' $$p_A + p_B - 2 p_A p_B = \underbrace{2 \bar p (1 - \bar p)}_{\text{shared}}
#'                             + \underbrace{y^2 / 2}_{\text{divergence}}$$ {#eq-het-split}
#' 
#' The first term is the heterozygosity a single merged pool at frequency $\bar p$
#' would produce under random mating. The second is what keeping the pools apart
#' adds on top of it. The split is that of Lamkey and Edwards [-@lamkey1999,
#' p. 34], who give, in the present notation, heterosis against the inbred
#' mid-parent as $d\,(2\bar p\bar q + y^2/2)$ and against the panmictic (random-mating)
#' mid-parent as $d\,y^2$, with $\bar q = 1 - \bar p$. Average both terms over loci
#' with $d_k \equiv 1$, so that the
#' weighting does not obscure the algebra, and they are exactly the $GD_T$ and
#' $GD_{BS}$ of the partition of @caballero2002 that @sec-subdivided derived and
#' `gd_partition()` computes (@tbl-het-partition-identity):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-partition-identity
#| tbl-cap: "Expected heterosis per locus under flat dominance ($d_k \\equiv 1$), split into its shared and divergence terms by `heterosis_partition()` (@eq-het-split), beside $GD_T$ and $GD_{BS}$ of `gd_partition()` on the full A x B factorial of the book's teaching scale (25 + 25 inbred lines, 2000 markers). Residual: absolute difference between the two columns."
hp <- heterosis_partition(pA, pB, rep(1, ctx$m)) / ctx$m
gp <- gd_partition(seq_len(ctx$N), ctx)
stopifnot(isTRUE(all.equal(hp[["shared"]],     gp[["GD_T"]],  tolerance = 1e-12)),
          isTRUE(all.equal(hp[["divergence"]], gp[["GD_BS"]], tolerance = 1e-12)))
fmt(data.frame(term       = c("shared", "divergence"),
               heterosis  = c(hp[["shared"]], hp[["divergence"]]),
               partition  = c(gp[["GD_T"]],   gp[["GD_BS"]]),
               residual   = c(abs(hp[["shared"]]     - gp[["GD_T"]]),
                              abs(hp[["divergence"]] - gp[["GD_BS"]]))), 12)

#' 
#' ::: {.callout-note}
#' ## The divergence term and $GD_{BS}$
#' 
#' The divergence term, $\sum_k d_k\,y_k^2/2$, **is** the divergence half of expected
#' heterosis, and with flat dominance ($d_k \equiv 1$), inbred parents and the
#' complete factorial it is $GD_{BS}$ itself. Under those conditions $GD_{BS}$ is,
#' by identity, one of the two additive terms of expected heterosis; that does not
#' make a gain in it a gain in the total (@sec-heterosis-flat). With a $d_k$
#' that varies across loci $GD_{BS}$ is the unweighted version of the term and the
#' identity holds for the weighted term only.
#' :::
#' 
#' One thing to be clear about before reading on. $GD_T$ is the gene diversity of
#' the *merged* population, and by @sec-subdivided it already contains $GD_{BS}$:
#' with inbred lines, $GD_T = GD_{BI} + GD_{BS}$. Expected F1 heterozygosity is
#' therefore $GD_{BI} + 2\,GD_{BS}$, the between-pool component counted twice --
#' once inside the shared term, once as the divergence term. That factor of two is
#' where the classical result sits. The heterosis of a cross between two
#' *random-mating* populations is $\sum_k d_k y_k^2$ [@falconer1996, Ch. 14],
#' exactly twice the divergence term of @eq-het-split. The two do not
#' conflict; they use different mid-parents. Theirs is two random-mating
#' populations, each carrying its own within-pool heterozygosity, so their $H$ is
#' the total above $\sum_k d_k (p_{Ak}q_{Ak} + p_{Bk}q_{Bk})$. Ours is two inbred
#' lines carrying none, so the whole F1 heterozygosity is heterosis, and the shared
#' term is the mean of the two pools' random-mating heterozygosities plus the half
#' of $\sum_k d_k y_k^2$ that $GD_T$ already holds.
#' 
#' That paragraph is an algebraic claim and it can be checked rather than asserted.
#' Subtract the random-mating mid-parent from the F1's total dominance value and
#' what is left is $\sum_k d_k y_k^2$, exactly twice this chapter's divergence term (@tbl-het-falconer-ch14):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-falconer-ch14
#| tbl-cap: "Total dominance value of an F1 between two inbred lines (`heterosis_partition()$total`), its random-mating mid-parent $\\sum_k d_k (p_{Ak}q_{Ak} + p_{Bk}q_{Bk})$, the mean of the within-pool crosses (every ordered pair of lines of one pool, drawn with replacement, averaged over the two pools), the difference between the first two, and twice the divergence term beside $\\sum_k d_k y_k^2$, for the chapter's pool pair and $d$ (seed 4); sums over loci, in the trait units of the $d_k$."

hpd  <- heterosis_partition(pA, pB, d)
mid_random_mating <- sum(d * (pA * (1 - pA) + pB * (1 - pB)))
within_cross <- function(W) {          # literal: all pairs of lines of one pool
  ij <- expand.grid(i = seq_len(nrow(W)), j = seq_len(nrow(W)))
  mean(heterosis_value((W[ij$i, ] + W[ij$j, ]) / 2, d))
}
mid_within <- (within_cross(U) + within_cross(V)) / 2
stopifnot(isTRUE(all.equal(hpd[["total"]] - mid_random_mating,
                           2 * hpd[["divergence"]])),
          isTRUE(all.equal(2 * hpd[["divergence"]], sum(d * (pA - pB)^2))),
          isTRUE(all.equal(mid_within, mid_random_mating)))
kv(c(F1_total          = hpd[["total"]],
     mid_random_mating = mid_random_mating,
     mean_within_pool_crosses = mid_within,
     difference        = hpd[["total"]] - mid_random_mating,
     twice_divergence  = 2 * hpd[["divergence"]],
     sum_d_y2          = sum(d * (pA - pB)^2)), 3)

#' 
#' The first number is what an F1 between two inbred lines gains over *its* mid-parent
#' of zero; the fourth is what the same F1 gains over a mid-parent of two random-mating
#' pools. They differ by `r fmt(mid_random_mating, 1)` units of dominance value that
#' the random-mating parents already carry themselves. Which mid-parent is the right
#' one is not a matter of convention: it is whichever one the programme actually
#' plants. @sec-heterosis-step1 measures the consequence of getting it wrong.
#' 
#' ### A third form: one minus the between-pool coancestry
#' 
#' The sum of the two components has a name of its own. $\theta_{AB} = \mathbf{w}_A'
#' \mathbf{f}^L \mathbf{w}_B$, with $\mathbf{w}_A$ and $\mathbf{w}_B$ the line-usage
#' weights rescaled to sum to 1 within each pool, is the between-pool coancestry, written $\theta_{AB}$ in
#' @sec-subdivided (whose drift paragraph, @sec-ct-species, writes $f_{AB}$ for it at census
#' weights) and in @sec-catalogue (later), and $\bar f^{L}_{AB}$ in
#' @sec-coancestry, where its complement is the heterozygous fraction of the F1s: on
#' the full factorial, where the line weights are uniform, it is the probability
#' that an allele drawn from a pool-A line and an allele drawn from a pool-B line
#' are identical in state. Its complement is the whole bracket (checked on the book's data in @tbl-het-theta-ab):
#' 
#' $$GD_T + GD_{BS} = 1 - \theta_{AB}$$ {#eq-het-theta-ab}
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-theta-ab
#| tbl-cap: "$GD_T + GD_{BS}$ from `gd_partition()` beside $1 - \\theta_{AB}$ from `theta_pools()` (@eq-het-theta-ab), on the full A x B factorial of the book's teaching scale (25 + 25 inbred lines, 2000 markers)."
tp <- theta_pools(seq_len(ctx$N), ctx)
stopifnot(isTRUE(all.equal(gp[["GD_T"]] + gp[["GD_BS"]], 1 - tp[["theta_AB"]],
                           tolerance = 1e-12)))
kv(c(shared_plus_divergence = gp[["GD_T"]] + gp[["GD_BS"]],
     one_minus_theta_AB     = 1 - tp[["theta_AB"]]), 8)

#' 
#' This one is algebra rather than simulation. `gd_partition()` defines
#' $GD_T = 1 - \bar f$ and $GD_{BS} = \tilde f - \bar f$ with
#' $\bar f = (\theta_A + 2\theta_{AB} + \theta_B)/4$ and
#' $\tilde f = (\theta_A + \theta_B)/2$, and the sum collapses to $1 - \theta_{AB}$.
#' Which is the shortest statement the chapter has to make: **expected F1
#' heterozygosity is one minus between-pool coancestry.** Everything else here is a
#' weighting of that quantity, or a way of splitting it. The same identity is
#' stated numerically for the book's data in @sec-hp-popgen, appears as the diagonal of
#' the coancestry matrix in @sec-coancestry (@tbl-diagonal), and is derived at the
#' level of the partition in @sec-subdivided (@sec-keystone and the $GD_{BS}$ row of
#' @tbl-keystone); this section adds the per-locus form.
#' 
#' ## A second identity, at the hybrid level {#sec-heterosis-hybrid-identity}
#' 
#' @sec-subdivided reports `GD_WI_hyb` (@tbl-keystone-check), the within-individual
#' gene diversity actually carried by the F1s, separately from the line-level partition, because with inbred
#' parents `GD_WI` is zero by construction and carries no signal. A hybrid's
#' self-coancestry is $1 - h_i/2$, with $h_i$ its heterozygous fraction, so
#' `GD_WI_hyb` is half the mean F1 heterozygosity, that is, half the observed heterozygosity $H_o$ of the F1s in @sec-hybrid-programme, and the two levels are linked by @eq-het-wi-hyb, checked in @tbl-het-wi-hyb:
#' 
#' $$2 \cdot GD_{WI\text{-}hyb} = GD_T + GD_{BS}$$ {#eq-het-wi-hyb}
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-wi-hyb
#| tbl-cap: "Both sides of @eq-het-wi-hyb on the full A x B factorial (25 + 25 inbred lines, 2000 markers), and the line-level $GD_{WI}$, which is zero with inbred parents."
stopifnot(isTRUE(all.equal(2 * gp[["GD_WI_hyb"]], gp[["GD_T"]] + gp[["GD_BS"]],
                           tolerance = 1e-12)),
          abs(gp[["GD_WI"]]) < 1e-12)
# also exact on a subset whose pair shares are the product of the usage weights:
# here a complete factorial of 5 pool-A by 8 pool-B lines
gs <- gd_partition(which(ctx$ped$a <= 5 & ctx$ped$b <= nA + 8), ctx)
stopifnot(isTRUE(all.equal(2 * gs[["GD_WI_hyb"]], gs[["GD_T"]] + gs[["GD_BS"]],
                           tolerance = 1e-12)))
kv(c(lhs = 2 * gp[["GD_WI_hyb"]], rhs = gp[["GD_T"]] + gp[["GD_BS"]],
     GD_WI = gp[["GD_WI"]]), sig = TRUE)

#' 
#' Exact on the full factorial, because every $A \times B$ pairing is present exactly
#' once. On a *selected* subset it is not guaranteed. There $GD_T$ and
#' $GD_{BS}$ are computed from the line-usage weights, which is what a random
#' re-pairing of the selected parents would give, while `GD_WI_hyb` scores the pairs
#' actually chosen. The gap, where there is one, is the pairing structure of the
#' subset.
#' `tests/testthat/test-dominance.R` asserts the identity to a tight tolerance on
#' the full factorial and, on one *random* hybrid subset of a smaller simulated set
#' (`tests/testthat/setup.R`), bounds the gap with a much looser, *relative*
#' tolerance. A subset chosen by an optimiser, which concentrates line
#' usage deliberately, is not covered by that bound. @sec-era-fhom, in the Metrics
#' and prediction part, measures the gap on four 60-hybrid selections at this book's
#' scale, of which three are distinct -- one random draw, one max-diversity greedy
#' and truncation on the index (the index-weighted greedy returns the truncation
#' set) -- none of them the output of a search run under the $\alpha$ budget, such
#' as the differential evolution of @sec-combinatorial, and reports the largest
#' departure of the four.
#' 
#' ## Inbreeding depression, and why it does not price $\alpha$ {#sec-heterosis-id}
#' 
#' The same model run backwards gives inbreeding depression ($ID$). A locus at frequency
#' $p$ in a population with inbreeding coefficient $F$ is heterozygous with
#' probability $2pq(1-F)$, so the mean declines linearly in $F$
#' [@falconer1996, Ch. 14]:
#' 
#' $$ID = 2F\sum_k d_k \, p_k q_k$$ {#eq-het-id}
#' 
#' At $F = 1$ that is exactly the *shared* term of `heterosis_partition()` evaluated
#' at $p_A = p_B = p$. So the depression of a pool driven to complete homozygosity
#' and the expected heterosis of a cross made *within* that same pool are one
#' quantity seen from two sides. That identity is the algebra of this chapter.
#' @mackay2020 describe heterosis and inbreeding depression as, to a considerable
#' extent, opposite sides of the same coin, on the basis of favourable alleles
#' dispersed between parents with directional dominance, and treat them alongside
#' transgressive segregation, which this chapter does not take up. The identity
#' needs no new machinery (@tbl-het-id-identity):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-id-identity
#| tbl-cap: "Inbreeding depression at $F = 1$ (`inbreeding_depression()`, @eq-het-id) beside the shared term of `heterosis_partition()` at $p_A = p_B$ (pool A of the chapter), and their absolute difference; sums over loci, in the trait units of the $d_k$."
stopifnot(isTRUE(all.equal(inbreeding_depression(pA, d),
                           heterosis_partition(pA, pA, d)[["shared"]],
                           tolerance = 1e-12)))
kv(c(inbreeding_depression = inbreeding_depression(pA, d),
     shared_term           = heterosis_partition(pA, pA, d)[["shared"]],
     deviation             = abs(inbreeding_depression(pA, d) -
                                   heterosis_partition(pA, pA, d)[["shared"]])), sig = TRUE)

#' 
#' The closed form is checked against simulated genotypes rather than against its
#' own algebra, which is what `ref_inbreeding_depression()` exists for: it draws
#' each genotype as identical by descent with probability $F$ and as two independent
#' alleles otherwise, so the two should agree to Monte Carlo error. @tbl-het-id-mc gives
#' the closed form, the mean of the eight simulated runs with different seeds, the
#' standard deviation of one run, and the standardised difference $z$:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-id-mc
#| tbl-cap: "Closed-form inbreeding depression at $F = 0.6$ on the first 300 loci of pool A (@eq-het-id) against `ref_inbreeding_depression()`: mean of 8 simulated runs of 20000 genotypes each (seeds 1 to 8), standard deviation of one run, and $z$, the difference of the mean from the closed form in standard errors of the mean (s.d. of the runs over $\\sqrt{8}$); sums over loci, in the trait units of the $d_k$ (`z` is dimensionless)."
k <- seq_len(300)
n_id <- 8
id_sim <- vapply(seq_len(n_id), function(s)
  ref_inbreeding_depression(pA[k], d[k], 0.6, n = 20000, seed = s), numeric(1))
id_closed <- inbreeding_depression(pA[k], d[k], 0.6)
id_se <- sd(id_sim) / sqrt(n_id)
kv(c(closed_form = id_closed, simulated_mean = mean(id_sim), mc_sd_one_run = sd(id_sim),
     z = (mean(id_sim) - id_closed) / id_se), 3)

#' 
#' Result. The standard deviation of one simulated run over the `r n_id` seeds is
#' `r fmt(sd(id_sim), 3)`; the mean of the `r n_id` runs differs from the closed form by
#' $`r fmt(mean(id_sim) - inbreeding_depression(pA[k], d[k], 0.6), 3)`$, which is
#' $`r fmt((mean(id_sim) - inbreeding_depression(pA[k], d[k], 0.6)) / (sd(id_sim) / sqrt(n_id)), 1)`$
#' standard errors of that mean. The closed form and the simulation agree within the
#' Monte Carlo error of this run (300 loci of one pool, $F = 0.6$).
#' 
#' Now the part that matters, because the obvious next step is wrong.
#' 
#' It is tempting to argue: $\alpha$ budgets a loss of gene diversity; with inbred
#' parents the quantity it budgets is $GD_T = 1 - \theta_S$ of the *selected*
#' hybrids, measured against random subsets of the same size (@tbl-keystone,
#' @sec-baseline), which is $GD_{BI} + GD_{BS}$ (at usage-weighted frequencies, the
#' mean over loci of $2\bar p_k\bar q_k$) and not $GD_{BI}$ alone; inbreeding
#' depression is $2F\sum_k d_k\,p_kq_k$; therefore spending $\alpha$ is paid in the
#' current cycle as inbreeding depression, and *that* is the price of the budget.
#' The algebra does not support that route (@tbl-het-inbred-zero).
#' 
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-inbred-zero
#| tbl-cap: "Largest absolute dominance contribution, `heterosis_value()`, of any pool-A line of the book's teaching scale (coded 0/1), in the trait units of the $d_k$."
stopifnot(max(abs(heterosis_value(rbind(U, V), d))) == 0)
kv(c(max_dominance_contribution_of_an_inbred_line = max(abs(heterosis_value(U, d)))))

#' 
#' Zero, exactly. A fully inbred line has no heterozygous loci, so its dominance
#' contribution is zero **whatever the pool's allele frequencies are**. (On the
#' simulated lines, coded 0/1, this holds for any matrix: no entry can equal 0.5, so
#' the check illustrates the algebra and tests nothing about the pool; it is
#' informative only on real genotypes, where the matrix can carry 0.5.) In a
#' programme whose parents are inbred lines, no parent carries a dominance
#' contribution, before or after the pool loses diversity. @eq-het-id describes the
#' gap between a hypothetical random-mating pool and its inbred derivatives, and
#' that gap *shrinks* as $p_kq_k$ shrinks -- but nothing in the programme stands at
#' the random-mating end of it. None of this says what happens to the hybrids.
#' 
#' ::: {.callout-warning}
#' ## Inbreeding depression is not the current-cycle price of the diversity budget
#' 
#' This is the same fact that makes $GD_{WI}$ exactly zero in the partition of
#' @sec-subdivided (@tbl-keystone), and it has the same cause: with inbred parents
#' there is no within-individual variation left to lose. It concerns the parents.
#' 
#' It does not follow that $\alpha$ carries no dominance cost in the product. With
#' flat dominance the mean heterosis of the selected hybrids per locus is
#' $2\,GD_{WI\text{-}hyb}$. It equals $GD_T + GD_{BS}$, computed at the
#' usage-weighted frequencies, when each pair of lines $(i, j)$ makes up the share
#' $w_{A,i}\,w_{B,j}$ of the selected crosses, the product of the within-pool usage
#' weights; the full factorial is one such case. That condition is sufficient, not
#' shown here to be necessary, and a set of chosen crosses need not satisfy it
#' (@sec-heterosis-hybrid-identity). A loss of $GD_T$
#' that is not matched by a gain of $GD_{BS}$ lowers that re-pairing expectation;
#' $GD_{BS}$ can move the other way, and the pairing of the chosen crosses can move
#' the realised value. The budget on $\alpha$ therefore fixes neither the sign nor the
#' size of the change in the heterosis of a plan, and with $d_k$ varying over loci
#' the unweighted terms do not fix it either. This chapter does not measure it on
#' selected sets.
#' 
#' Whether $\alpha$ is also paid later, as lost response, is a different question.
#' @sec-response-genic links gene diversity to genic variance for an additive trait
#' (no dominance, no epistasis), inbred parents and the complete $A \times B$
#' factorial: the link runs only through $GD_{WS}$, which is not what $\alpha$
#' budgets. It states a condition under which genic variance moves in proportion to
#' $GD_{WS}$ that is sufficient, though not necessary -- over the trait loci, the
#' mean of the within-pool term in a constant ratio to $GD_{WS}$, and its
#' covariance with squared effect zero or also in a constant ratio -- and does not
#' test it. It also states that its within-pool conclusion is not established for a
#' trait with dominance, which is the model here. This chapter does not establish it
#' either, and so does not say that the cost of $\alpha$ arrives in the additive
#' variance. @sec-cycles runs selection under the budget on an additive index.
#' 
#' And inbreeding depression **is** the live quantity wherever the population is
#' only partially inbred ($0 < F < 1$: the F2, F3 and F4 generations that
#' @sec-sizing sizes, where $F$ is still climbing). **This book does not model it
#' there.** @sec-sizing lists phenotypic inbreeding depression among what it does not
#' model (its SA9), and the only place the book applies the quantity to a population is at $F = 1$
#' (@sec-alphasimr), where it is the shared term of @eq-het-split. The one other evaluation, at
#' $F = 0.6$ in @tbl-het-id-mc, checks the formula against simulation on 300 loci of one
#' pool and is not a partially inbred generation of the programme. @eq-het-id gives the
#' expected depression at inbreeding coefficient $F$ relative to random mating;
#' @sec-genomic-era writes the same formula for the crossing block without computing
#' it, and the book computes it for no partially inbred generation.
#' :::
#' 
#' Expected heterosis of the product under a change of the pool frequencies is a
#' further question. @sec-heterosis-flat answers it for the neutral case: under
#' drift the shared term lost and the divergence term gained cancel in expectation
#' over the draw (@eq-het-bn-halves), so expected hybrid heterosis over the inbred
#' mid-parent is invariant for a $d$ drawn independently of the frequencies, although
#' gene diversity is lost. Under selection the frequencies move directionally and
#' expected heterosis can move either way; the chapter does not measure it
#' (@sec-heterosis-alignment varies where $d$ sits at fixed frequencies, which is a
#' different experiment). Whether the diversity loss is a cost later, in the variance
#' available to select on, is the question of @sec-response-genic, answered there
#' only for an additive trait.
#' 
#' ## When genetic distance predicts heterosis exactly {#sec-heterosis-distance}
#' 
#' Before the corrections start, one special case is worth having, because in it
#' marker distance and heterosis are the same number.
#' 
#' Set $d_k \equiv d$, constant across loci. Then $H$ stops being a weighted count and
#' becomes a plain one: $d$ times the number of loci at which the two parents differ.
#' For inbred lines that count is exactly what the coancestry kernel of
#' @sec-coancestry measures, so for a cross between pool-A line $i$ and pool-B line $j$
#' 
#' $$H_{ij} = d\,m\,(1 - f^L_{ij}) = d\,m\,\mathrm{MRD}_{ij}^2$$ {#eq-het-distance}
#' 
#' where $\mathrm{MRD}_{ij}$ is the modified Rogers distance between the two lines.
#' @tbl-het-distance checks both equalities on the full factorial.
#' 
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-distance
#| tbl-cap: "Largest absolute difference over the full A x B factorial between the heterosis under flat dominance ($d_k \\equiv 1$) and $m(1 - f^L_{ij})$, and between it and $m \\mathrm{MRD}_{ij}^2$ (@eq-het-distance), in the trait units of the $d_k$."
h1 <- heterosis_value(ctx$X, rep(1, ctx$m))
fL <- molecular_coancestry(L / 2)
ab <- cbind(ctx$ped$a, ctx$ped$b)
stopifnot(max(abs(h1 - ctx$m * (1 - fL[ab]))) < 1e-9,
          max(abs(h1 - ctx$m * mrd_matrix(L / 2)[ab]^2)) < 1e-9)
kv(c(vs_coancestry = max(abs(h1 - ctx$m * (1 - fL[ab]))),
     vs_mrd        = max(abs(h1 - ctx$m * mrd_matrix(L / 2)[ab]^2))), sig = TRUE)

#' 
#' Both residuals are at machine precision. Under flat dominance, heterosis and
#' molecular coancestry are one statistic seen twice -- the identity of the modified
#' Rogers distance with coancestry is Trap 1 of @sec-stages, met later; the link to
#' heterosis is made here -- and the diversity kernel this whole book runs on turns out
#' to be the right object for the heterosis question as well.
#' 
#' Flat $d$ is a sufficient condition for $H$ to be a function of marker distance
#' alone. It is a strong condition, and once $d$ varies across the loci at which
#' parents differ, two crosses at the same distance can differ by *which* loci they
#' differ at. With the
#' gamma-distributed dominance effects used everywhere else in this chapter the relationship
#' survives but stops being an identity (@tbl-het-cor-d):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-cor-d
#| tbl-cap: "Correlation over the 625 crosses of the full factorial between heterosis and $1 - f^L_{ij}$, under flat dominance (`cor_uniform_d`) and under the gamma-distributed $d$ of the chapter (`cor_real_d`; shape 2, rate 4, seed 4). Dimensionless."
kv(c(cor_uniform_d = cor(h1, 1 - fL[ab]),
     cor_real_d    = cor(heterosis_value(ctx$X, d), 1 - fL[ab])), 3)

#' 
#' A correlation of `r round(cor(heterosis_value(ctx$X, d), 1 - fL[ab]), 2)` is a
#' useful predictor and a poor identity. Two things move it, and both are properties
#' of the germplasm rather than of the statistic: how $d$ is spread over the loci at
#' which the parents differ, which is what @sec-heterosis-alignment is about, and --
#' once the premise that the marker panel is the set of dominance loci (@sec-heterosis-premises) is relaxed -- how well the panel tags the causal loci.
#' Under flat $d$ on a panel that *is* the causal set the correlation is 1 by
#' @eq-het-distance. Departing from either condition generally lowers it -- not
#' always, since a $d$ that varies only across loci at which no pair of parents
#' differs changes no $H_i$ at all -- and by how much is something this chapter does
#' not attempt to predict.
#' 
#' ## Divergence is not a bonus {#sec-heterosis-flat}
#' 
#' Read `divergence` as free money and you will reach for $F_{ST}$. Do not.
#' 
#' Draw the pools further apart and watch all three terms (@tbl-het-sweep). Nothing
#' here is selected. The claim to be tested is an expectation (@eq-het-bn-total,
#' @eq-het-bn-halves); the sweep has one draw per row, so it can show that the
#' totals stay close to the expected level and that the two changes are of the same
#' size, not that they are equal. The expectation is tested on replicate draws in
#' @tbl-het-sweep-replicates.
#' Each point re-draws both pools from the *same* ancestral frequencies -- the
#' ancestral vector is fixed by `seed = 5` and shared across the sweep, while the two
#' pool-frequency vectors are fresh Balding-Nichols draws [@balding1995] at each `fst`
#' (@sec-notation), and the line genotypes are drawn anew from them. Rows therefore
#' differ in $F_{BN}$ and also in the random draw of the frequencies and of the
#' lines.
#' 
#' Two quantities are kept apart in this chapter, each with its own symbol
#' (@sec-hp-inbreeding, @sec-notation). $F_{BN}$ is the Balding-Nichols parameter of
#' the simulation, `fst` in the code: the variance of a pool's allele frequency
#' around the ancestral one $p^{*}$ (@eq-balding-nichols, stated later, in @sec-simulating-crosses; a quantity of the draw, never observed; $q^{*} = 1 - p^{*}$), in units of $p^{*}(1-p^{*})$. Every expectation below is a
#' function of $F_{BN}$. $F_{ST}$ is the statistic $GD_{BS}/GD_T$ computed on the
#' pools' frequencies [@caballero2002, Eq. 8], which under Balding-Nichols
#' estimates approximately $F_{BN}/(2 - F_{BN})$ rather than $F_{BN}$
#' (@sec-notation) and is larger again on finite pools. Where the text says that
#' $F_{ST}$ "is a function of the frequencies only" (@sec-heterosis-alignment)
#' it means the statistic. The two are not interchangeable: $F_{BN}$ is a parameter
#' of the draw, not a function of the realised frequencies. The expectations of
#' this section and of @sec-heterosis-relocation are over the draw at a given
#' $F_{BN}$, none is conditional on a realised $F_{ST}$, whereas the management
#' statements of @sec-heterosis-step5 and @sec-heterosis-step8 concern the
#' statistic of a realised pool pair. $d$ enters neither.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-sweep
#| tbl-cap: "Neutral divergence sweep. For each target `fst` (the Balding-Nichols parameter), both pools are redrawn from one fixed ancestral frequency vector (seed 5) at the book's teaching scale (25 + 25 inbred lines, 2000 markers); one draw per row, no replication. Shared, divergence and total: expected heterosis per locus at $d_k \\equiv 1$ (@eq-het-split). Last three columns: the complementarity statistics of `pool_complementarity()`."
sweep_het <- function(fst, seed = 5) {     # seed 5: the one-draw sweep
  cf <- modifyList(book_cfg, list(fst = fst, seed = seed))   # simulate_lines() seeds
  Lf <- simulate_lines(cf)
  pl <- rep(c("A", "B"), c(cf$n_pool_A, cf$n_pool_B))
  Pf <- pool_freqs(Lf / 2, pl)
  hp <- heterosis_partition(Pf["A", ], Pf["B", ], rep(1, cf$m)) / cf$m
  cm <- pool_complementarity(Lf / 2, pl)
  data.frame(fst = fst, shared = hp[["shared"]], divergence = hp[["divergence"]],
             total = hp[["total"]],
             frac_opposite_fixed = cm[["frac_opposite_fixed"]],
             mean_abs_delta_p = cm[["mean_abs_delta_p"]],
             mean_sq_delta_p = cm[["mean_sq_delta_p"]])
}
sw <- do.call(rbind, lapply(c(0.02, 0.05, 0.10, 0.20, 0.30, 0.45), sweep_het))
# Read again in @sec-heterosis-step5: no marker is fixed for opposite alleles
# at any grid point up to fst = 0.10, while the divergence term has already
# more than doubled between fst = 0.02 and 0.10. True of THIS draw (pool seed 5),
# not of every pool seed: counted in @tbl-het-sweep-replicates.
stopifnot(all(sw$frac_opposite_fixed[sw$fst <= 0.10] == 0),
          sw$divergence[sw$fst == 0.10] > 2 * sw$divergence[sw$fst == 0.02])
fmt(sw, 4)

#' 
#' Across the sweep the divergence term rises by a factor of
#' `r round(max(sw$divergence)/min(sw$divergence), 1)`. The comparison that matters
#' is in absolute units, not in ratios: divergence gains
#' `r round(sw$divergence[nrow(sw)] - sw$divergence[1], 4)` per locus and the shared
#' term loses `r round(sw$shared[1] - sw$shared[nrow(sw)], 4)`. The two changes are
#' not equal in this draw, because each row is one sample of both pools; the
#' expectation says they are equal, and the sweep shows them within
#' `r round(100 * abs((sw$divergence[nrow(sw)] - sw$divergence[1]) / (sw$shared[1] - sw$shared[nrow(sw)]) - 1), 0)` %
#' of each other; how far apart other draws are is in @tbl-het-sweep-replicates. The total
#' does not move in expectation, and in this draw the six totals lie between
#' `r round(min(sw$total), 4)` and `r round(max(sw$total), 4)` (the `total` column of
#' @tbl-het-sweep).
#' 
#' ### The two terms, term by term
#' 
#' The algebra is one line. Pool A and pool B are drawn *independently* around a
#' common ancestral frequency $p^{*}$, so $\mathbb{E}[p_A] = \mathbb{E}[p_B] = p^{*}$ and
#' $\mathbb{E}[p_A p_B] = p^{*2}$. Therefore
#' 
#' $$\mathbb{E}\left[p_A + p_B - 2 p_A p_B\right] = 2p^{*}(1-p^{*}),$$ {#eq-het-bn-total}
#' 
#' which contains no $F_{BN}$ at all. With ancestral frequencies drawn uniformly on
#' $[`r anc[1]`, `r anc[2]`]$ the predicted level is $\mathbb{E}[2p^{*}(1-p^{*})] =$ `r round(Ep, 4)`,
#' against a simulated mean of `r round(mean(sw$total), 4)` across the whole sweep
#' (the six rows range from `r round(min(sw$total), 4)` to `r round(max(sw$total), 4)`).
#' 
#' That the *sum* is flat is the headline, but the Balding-Nichols model predicts
#' each half separately, which is the sharper statement. Under it
#' $\mathrm{Var}(p_A) = \mathrm{Var}(p_B) = F_{BN}\,p^{*}(1-p^{*})$, so
#' $\mathrm{Var}(\bar p) = F_{BN}\,p^{*}(1-p^{*})/2$ and $\mathrm{Var}(y) = 2F_{BN}\,p^{*}(1-p^{*})$.
#' Substituting:
#' 
#' $$\mathbb{E}\left[2\bar p(1 - \bar p)\right] = 2p^{*}(1-p^{*})\left(1 - \tfrac{F_{BN}}{2}\right),
#' \qquad
#' \mathbb{E}\left[y^2/2\right] = F_{BN}\,p^{*}(1-p^{*})$$ {#eq-het-bn-halves}
#' 
#' The shared term loses $F_{BN}\,p^{*}(1-p^{*})$ and the divergence term gains
#' $F_{BN}\,p^{*}(1-p^{*})$ in expectation over the draw of the pools: the same expression with
#' opposite signs, exactly and at every value of $F_{BN}$, not approximately. Both predictions are parameter-free once the
#' ancestral distribution is fixed, so they can be laid straight on top of the sweep (@tbl-het-sweep-bn,
#' @fig-heterosis-sweep):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-sweep-bn
#| tbl-cap: "Measured shared and divergence terms of @tbl-het-sweep (per locus, $d_k \\equiv 1$) beside their Balding-Nichols predictions (@eq-het-bn-halves), computed with no fitted parameter from $E[2p^{*}(1-p^{*})]$ for ancestral $p^{*}$ uniform on [0.05, 0.95]."
stopifnot(isTRUE(all.equal(Ep, integrate(function(p) 2 * p * (1 - p) / diff(anc),
                                         anc[1], anc[2])$value)))
sw$pred_shared    <- Ep * (1 - sw$fst / 2)
sw$pred_divergence <- Ep * sw$fst / 2
fmt(sw[, c("fst", "shared", "pred_shared", "divergence", "pred_divergence")], 4)

#' 
## -----------------------------------------------------------------------------
#| label: fig-heterosis-sweep
#| fig-cap: "Expected heterosis per locus at $d_k \\equiv 1$ (total, black filled circles) and its shared (grey triangles) and divergence (black open squares) components (@eq-het-split) as the pools are driven apart by drift alone, against the target Balding-Nichols `fst` ($F_{BN}$). Each point is one draw of both pools from one fixed ancestral frequency vector (seed 5) at the book's teaching scale (25 + 25 inbred lines, 2000 markers), with no replication. Dashed lines are the Balding-Nichols predictions for the shared (grey) and divergence (black) components separately (@eq-het-bn-halves), with no fitted parameter; the dotted line is the mean total over the sweep. Nothing is selected."
#| fig-alt: "Line chart of expected heterosis per locus against target fst from 0.02 to 0.45. The divergence component rises from near zero, the shared component falls by nearly the same amount (the two changes differ by a few per cent in this draw), and their total stays nearly flat; dashed lines show the Balding-Nichols prediction for each component and a dotted line the mean total."
plot(sw$fst, sw$total, type = "b", pch = 19, col = book_pal[["ink"]], ylim = c(0, 0.40),
     xaxt = "n", panel.first = grid(nx = NA, ny = NULL),
     xlab = expression("target " * F[BN] * " between pools"),
     ylab = expression("expected heterosis per locus (units of " * d * ", " * d[k] == 1 * ")"))
lines(sw$fst, sw$shared, type = "b", pch = 17, col = book_pal[["mid"]])
lines(sw$fst, sw$divergence, type = "b", pch = 0, col = book_pal[["ink"]])
lines(sw$fst, sw$pred_shared, lty = 2, col = book_pal[["mid"]])
lines(sw$fst, sw$pred_divergence, lty = 2, col = book_pal[["ink"]])
abline(h = mean(sw$total), lty = 3, col = book_pal[["ink"]])
axis(1, at = sw$fst, labels = sprintf("%.2f", sw$fst), cex.axis = 0.85,
     gap.axis = 0)                                        # every grid point
legend("right", c("total", "shared", "divergence", "Balding-Nichols, shared",
                  "Balding-Nichols, divergence", "mean total"), bty = "n", cex = 0.8,
       pch = c(19, 17, 0, NA, NA, NA), lty = c(NA, NA, NA, 2, 2, 3),
       col = book_pal[c("ink", "mid", "ink", "mid", "ink", "ink")])

#' 
#' In this draw the measured divergence sits above its prediction at every `fst`, and
#' the measured shared term below it by a similar amount. Estimating the frequencies
#' produces an offset of this form in expectation; one draw per row cannot separate
#' that offset from the scatter between draws, which takes the replicates of
#' @tbl-het-sweep-replicates. The
#' pool frequencies are estimated from `r book_cfg$n_pool_A` and
#' `r book_cfg$n_pool_B` sampled lines, and a frequency estimated from $n$ lines
#' carries sampling variance $\mathrm{Var}(\hat p) = pq/n$. Conditional on the true pool frequencies,
#' $\mathbb{E}[\hat y^2/2] = y^2/2 + [\mathrm{Var}(\hat p_A) + \mathrm{Var}(\hat p_B)]/2$ and
#' $\mathbb{E}[2\hat{\bar p}(1 - \hat{\bar p})] = 2\bar p(1 - \bar p) - [\mathrm{Var}(\hat p_A) + \mathrm{Var}(\hat p_B)]/2$:
#' equal and opposite, so the total estimated from sample frequencies is unbiased
#' while each half is not.
#' 
#' The offset is not constant along the sweep. It is proportional to
#' $\mathbb{E}[p_Aq_A + p_Bq_B]$, which the pools themselves erode as they diverge,
#' so it shrinks with $(1 - F_{BN})$: about
#' `r round(Ep * (1 - sw$fst[1]) * (1 / book_cfg$n_pool_A + 1 / book_cfg$n_pool_B) / 4, 4)`
#' per locus at `fst =` `r sw$fst[1]`, down to
#' `r round(Ep * (1 - sw$fst[nrow(sw)]) * (1 / book_cfg$n_pool_A + 1 / book_cfg$n_pool_B) / 4, 4)`
#' at `fst =` `r sw$fst[nrow(sw)]`, against measured gaps of
#' `r round(sw$divergence[1] - sw$pred_divergence[1], 4)` and
#' `r round(sw$divergence[nrow(sw)] - sw$pred_divergence[nrow(sw)], 4)`.
#' 
#' Those two pairs do not agree equally well. At `fst =` `r sw$fst[1]` prediction
#' and measurement are within
#' `r round(100 * abs((sw$divergence[1] - sw$pred_divergence[1]) / (Ep * (1 - sw$fst[1]) * (1 / book_cfg$n_pool_A + 1 / book_cfg$n_pool_B) / 4) - 1))` %
#' of each other; at `fst =` `r sw$fst[nrow(sw)]` the measured gap is
#' `r round(100 * (1 - (sw$divergence[nrow(sw)] - sw$pred_divergence[nrow(sw)]) / (Ep * (1 - sw$fst[nrow(sw)]) * (1 / book_cfg$n_pool_A + 1 / book_cfg$n_pool_B) / 4)))` %
#' *below* the predicted offset. The formula gives an expectation; each row of the
#' sweep is one draw of `r book_cfg$m` loci at one seed, and the scatter of that
#' draw is not constant either. $\mathrm{Var}(y)$ is $2F_{BN}\,p^{*}(1-p^{*})$, so the
#' per-locus divergence $y^2/2$ has a variance that grows with $F_{BN}$ while the
#' number of loci averaging it stays fixed -- the high-`fst` rows are the noisy
#' ones, and the agreement at the bottom of the sweep is the more informative of the
#' two. In this draw the offset is the right order and the right sign at both ends; it
#' is not a per-point prediction, and nothing below rests on it being one.
#' 
#' The replicates separate the offset from the scatter. @tbl-het-sweep-replicates
#' repeats the sweep over 100 pool seeds, seed 5 of @tbl-het-sweep among them; each seed redraws
#' the ancestral frequencies, both pools and the lines. The mean gaps and the mean
#' total are asserted equal to their expectations within four Monte Carlo standard
#' errors.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-sweep-replicates
#| tbl-cap: "The sweep of @tbl-het-sweep repeated over pool seeds 1 to 100 (the unit of replication is one seed: ancestral frequencies, both pools and lines). Per locus at $d_k \\equiv 1$: `offset`, the expected sample-frequency offset; `div_gap` and `shared_gap`, mean over seeds of measured minus Balding-Nichols prediction, with their s.d. over seeds (`sd_div_gap`, `sd_shared_gap`); `total`, mean total (expected value: $E[2p^{*}(1-p^{*})]$). `opp_zero`: number of seeds with `frac_opposite_fixed` exactly zero at that grid point."
rp <- do.call(rbind, lapply(1:100, function(s)
  cbind(seed = s, do.call(rbind, lapply(sw$fst, sweep_het, seed = s)))))
rp$offset     <- Ep * (1 - rp$fst) * (1 / book_cfg$n_pool_A + 1 / book_cfg$n_pool_B) / 4
rp$div_gap    <- rp$divergence - Ep * rp$fst / 2
rp$shared_gap <- rp$shared - Ep * (1 - rp$fst / 2)
by_fst <- function(x, f) as.vector(tapply(x, rp$fst, f))
mcse   <- function(x) sd(x) / sqrt(length(x))
stopifnot(                                  # tolerance: 4 Monte Carlo s.e.
  abs(by_fst(rp$div_gap - rp$offset, mean))    < 4 * by_fst(rp$div_gap, mcse),
  abs(by_fst(rp$shared_gap + rp$offset, mean)) < 4 * by_fst(rp$shared_gap, mcse),
  abs(by_fst(rp$total, mean) - Ep)             < 4 * by_fst(rp$total, mcse))
per_seed <- split(rp, rp$seed)
count    <- function(f) sum(vapply(per_seed, f, logical(1)))
# relative difference between the two end-to-end changes, one value per seed
change_diff <- vapply(per_seed, function(r)
  abs((r$divergence[nrow(r)] - r$divergence[1]) / (r$shared[1] - r$shared[nrow(r)]) - 1),
  numeric(1))
gap_ratio <- function(f) quantile((rp$div_gap / rp$offset)[rp$fst == f], c(0.1, 0.9))
n_both    <- count(function(r) all(r$div_gap > 0 & r$shared_gap < 0))
n_opp0    <- count(function(r) all(r$frac_opposite_fixed[r$fst <= 0.10] == 0))
n_msdp    <- count(function(r) all(diff(r$mean_sq_delta_p) > 0))
first_1pc <- table(vapply(per_seed, function(r)
  r$fst[which(r$frac_opposite_fixed > 0.01)[1]], numeric(1)), useNA = "ifany")
first_txt <- paste0("`fst` = ", names(first_1pc), " in ", first_1pc, collapse = ", ")
fmt(data.frame(fst = sw$fst, offset = by_fst(rp$offset, mean),
               div_gap = by_fst(rp$div_gap, mean), sd_div_gap = by_fst(rp$div_gap, sd),
               shared_gap = by_fst(rp$shared_gap, mean),
               sd_shared_gap = by_fst(rp$shared_gap, sd), total = by_fst(rp$total, mean),
               opp_zero = by_fst(rp$frac_opposite_fixed == 0, sum)), 4)

#' 
#' Over the `r length(per_seed)` seeds the two end-to-end changes differ from each
#' other by a median of `r fmt(100 * median(change_diff), 1)` % and by at most
#' `r fmt(100 * max(change_diff), 0)` %. Divergence above and shared term below their
#' predictions at every grid point, as in the draw of @tbl-het-sweep, occurs in `r n_both`
#' seeds. The central 80 % range of the divergence gap over the expected offset is
#' `r fmt(gap_ratio(min(sw$fst))[1], 2)` to `r fmt(gap_ratio(min(sw$fst))[2], 2)` at
#' `fst =` `r min(sw$fst)` and `r fmt(gap_ratio(max(sw$fst))[1], 2)` to
#' `r fmt(gap_ratio(max(sw$fst))[2], 2)` at `fst =` `r max(sw$fst)`: a single draw
#' reads the offset well only at low divergence.
#' 
#' What changes by an order of magnitude along the sweep is not the offset but the
#' signal it sits on: at `fst = 0.02` the offset exceeds the predicted divergence of
#' `r round(sw$pred_divergence[1], 4)`, and by `fst = 0.45` it is a small fraction of
#' it. In expectation a pool pair's *apparent* divergence overstates its true
#' divergence, relatively most when the true divergence is small and the number of
#' lines sampled per pool is small.
#' 
#' ::: {.callout-warning}
#' ## Every unit of divergence is paid for out of the shared term, $GD_T$
#' 
#' Under neutral divergence the trade is one for one in expectation.
#' Drifting the pools apart does not create expected heterosis over the inbred
#' mid-parent; it relocates it from the shared term to the divergence term. A
#' programme that maximises $F_{ST}$ by drift has bought none of it, in expectation,
#' and has spent gene diversity to do it. The excess of between-pool over
#' within-pool crosses, $\sum_k d_k y_k^2$, does rise (for $d_k > 0$): the
#' within-pool crosses are what lose.
#' :::
#' 
#' The term that pays unit for unit is the shared term, $GD_T$, which contains
#' $GD_{BS}$; it is not the within-pool term $GD_{WS}$ (the $GD_{BI}$ of the budget argument of
#' @sec-heterosis-id, since $GD_{WS} = GD_{WI} + GD_{BI}$ and $GD_{WI} = 0$ with inbred parents). With inbred parents and the
#' complete factorial $GD_{WS}$ then falls by **twice** what $GD_{BS}$ gains, the
#' accounting derived in @sec-keystone, here with $GD_{BS}$ gaining the
#' $F_{BN}\,p^{*}(1-p^{*})$ of @eq-het-bn-halves per locus. Both
#' statements are expectations over the draw of the pools, and the chapter does not
#' measure $GD_{WS}$ along the sweep.
#' This is the reason behind @sec-stages Trap 3, in the Metrics and prediction
#' part. That section states that, in a neutral sweep, the frequency-side divergence
#' statistic `mean_sq_delta_p` equals $2\,F_{ST}\,GD_T$ (equal pool sizes) and so does not decouple from
#' $F_{ST}$, that what does decouple from it is expected heterosis, and that
#' $F_{ST}$ should not be pushed up as a target; it points here for the
#' expected heterosis. @tbl-het-sweep and @fig-heterosis-sweep illustrate that
#' result, one draw per row. This chapter supplies arguments
#' against a high value only (here and in @sec-heterosis-relocation): no lower edge,
#' no bounds, no width and no procedure for a band, and nothing here makes $GD_{BS}$ a target
#' (@tbl-keystone).
#' 
#' ## What actually buys heterosis {#sec-heterosis-alignment}
#' 
#' If neutral divergence leaves the expected heterosis of a between-pool cross
#' unchanged, why cross between groups at all? Two comparisons are involved.
#' Against within-pool crosses, or a random-mating mid-parent, between-pool crosses
#' are ahead in expected dominance value by $\sum_k d_k y_k^2$
#' (@tbl-het-falconer-ch14), which neutral drift raises in expectation for
#' $d_k > 0$: no association between $d$ and the divergence is needed for that
#' comparison. The heterosis of the between-pool cross over its own inbred
#' mid-parent is another quantity, and where $d$ sits relative to the frequencies
#' does change it. Its divergence term, $\sum_k d_k y_k^2 / 2$, is a *weighted*
#' sum; under drift $d$ and the frequencies are independent, which is why the
#' expected total was flat. How real heterotic groups are diverged with respect to
#' $d$ is an empirical question on which this chapter has no data.
#' 
#' ### Alignment is a covariance
#' 
#' The role of that weighting can be isolated as a number. A sum of products is $m$ times
#' a mean times a mean, plus $m$ times a covariance -- the population covariance
#' with divisor $m$, which is why the chunk rescales `cov()`:
#' 
#' $$\sum_k d_k\,y_k^2 / 2 = \frac{m}{2}\Big[\, \bar d \, \overline{y^2}
#'   + \mathrm{cov}(d,\, y^2) \,\Big]$$ {#eq-het-alignment}
#' 
#' @tbl-het-alignment-identity evaluates the two sides on the chapter's pools:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-alignment-identity
#| tbl-cap: "The two sides of @eq-het-alignment on the chapter's pool pair and $d$: the sum over loci (`divergence`) and the same quantity rebuilt from the two means and the covariance (`from_parts`). Trait units of the $d_k$."
y2 <- (pA - pB)^2
stopifnot(isTRUE(all.equal(sum(d * y2 / 2),
  ctx$m / 2 * (mean(d) * mean(y2) + cov(d, y2) * (ctx$m - 1) / ctx$m))))
kv(c(divergence = sum(d * y2 / 2),
     from_parts = ctx$m / 2 * (mean(d) * mean(y2) + cov(d, y2) * (ctx$m - 1) / ctx$m)), 5)

#' 
#' In the bracket, $\overline{y^2}$ is the only factor a frequency statistic
#' contains (with inbred parents $GD_{BS} = \overline{y^2}/2$, the numerator of
#' $F_{ST}$). Neither $\bar d$, which multiplies it, nor the covariance is a
#' function of the frequencies. **Alignment is $\mathrm{cov}(d, y^2)$**: the part of
#' the divergence term that depends on which loci carry which $d_k$, given $\bar d$
#' and $\overline{y^2}$. No statistic computed from allele frequencies alone can
#' contain it, because $d$ does not appear in one.
#' 
#' ### The scenarios
#' 
#' Hold the pools fixed, hold $F_{ST}$ fixed, hold the multiset of dominance
#' effects fixed, and change only which locus gets which $d_k$. `aligned` gives
#' the largest $d_k$ to the largest $y_k^2$, `anti-aligned` does the reverse, and
#' `independent` is the draw as made (@tbl-het-alignment, @fig-heterosis-alignment):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-alignment
#| tbl-cap: "Expected heterosis of one pool pair (25 + 25 inbred lines, 2000 markers) under three placements of the same dominance effects across loci: largest $d_k$ on largest $y_k^2$ (aligned), the reverse (anti-aligned), and as drawn (independent; $d_k$ gamma with shape 2 and rate 4, seed 4). `cor_d_y2`: correlation between $d$ and $y^2$ over loci. Shared, divergence, total: sums over loci, in the trait units of the $d_k$. Relative: total over the total of the independent placement."
# mathematically equal y2 can differ in the last bit: order on the rounded value,
# so that ties are broken by locus order
mk <- function(dec) { v <- numeric(ctx$m); v[order(round(y2, 9))] <- sort(d, decreasing = dec); v }
scen <- list(`anti-aligned` = mk(TRUE), `independent` = d, `aligned` = mk(FALSE))
al <- do.call(rbind, lapply(names(scen), function(n) {
  h <- heterosis_partition(pA, pB, scen[[n]])
  data.frame(scenario = n, cor_d_y2 = cor(scen[[n]], y2),
             shared = h[["shared"]], divergence = h[["divergence"]], total = h[["total"]])
}))
al$relative <- al$total / al$total[al$scenario == "independent"]
fmt(al, 3)

#' 
## -----------------------------------------------------------------------------
#| label: fig-heterosis-alignment
#| fig-height: 5.2
#| fig-cap: !expr sprintf("Expected heterosis of one simulated pool pair (25 + 25 inbred lines, 2000 markers, pool seed 1, `fst` = 0.15; one draw of $d_k$, gamma with shape 2 and rate 4, seed 4) under three placements of the same dominance effects across loci (@tbl-het-alignment), as stacked shared (grey) and divergence (black) terms, summed over loci in the trait units of the $d_k$; the label above each bar is its total relative to the independent placement. The same two pools, the same $F_{ST}$, and the same set of dominance effects in all three bars -- only their placement across loci differs. The aligned total is %.2f times the anti-aligned total (ties in $y^2$ broken by locus order); most of the difference is in the shared term, and these are three placements, not the range over all placements. $F_{ST}$ cannot see any of this, because $d$ does not enter it.", max(al$total) / min(al$total))
#| fig-alt: "Stacked bar chart with three bars, anti-aligned, independent and aligned, each split into a shared and a divergence part of expected heterosis. The bars rise from anti-aligned to aligned, and each is labelled with its total relative to the independent bar."
bars <- function(col, ...) barplot(rbind(al$shared, al$divergence), beside = FALSE,
                                   col = col, border = NA, ...)
bars(NA, names.arg = al$scenario, ylab = expression("expected heterosis, summed over loci (trait units of " * d[k] * ")"),
     xlab = "placement of the dominance effects across loci")
grid(nx = NA, ny = NULL)                        # grid first, bars and labels over it
bp <- bars(book_pal[c("mid", "ink")], add = TRUE, axes = FALSE, names.arg = rep("", nrow(al)))
legend("topleft", c("shared", "divergence"), fill = book_pal[c("mid", "ink")],
       bty = "n", cex = 0.8, border = NA)
lab <- sprintf("%.2fx", al$relative)
y0  <- al$total + 0.015 * diff(par("usr")[3:4])
rect(bp - strwidth(lab, cex = 0.8) / 2 - 0.03, y0 - 0.3 * strheight(lab, cex = 0.8),
     bp + strwidth(lab, cex = 0.8) / 2 + 0.03, y0 + 1.3 * strheight(lab, cex = 0.8),
     col = "white", border = NA)                # halo: no grid line through a label
text(bp, y0, lab, adj = c(0.5, 0), cex = 0.8, xpd = NA)

#' 
#' $F_{ST}$ is identical in all three rows of @tbl-het-alignment and in all three bars of
#' @fig-heterosis-alignment -- it is a function of the frequencies only, and $d$
#' never enters it. The aligned total is
#' `r round(max(al$total)/min(al$total), 2)` times the anti-aligned total in this
#' generating model (one pool pair and one gamma draw of $d$, not varied; ties in
#' $y^2$ broken by locus order, and the range over the other tie-breakings is given
#' after @tbl-het-alignment-cov). These are
#' three placements, not the range over placements: other assignments of $d$ to loci
#' fall outside it (@tbl-het-alignment-cov).
#' 
#' ### Isolating the divergence channel
#' 
#' Sorting $d$ against $y^2$ moves the *shared* term as well, because $y^2$ is not
#' independent of $2\bar p(1 - \bar p)$ (in this draw a locus with a large frequency
#' difference tends to sit at an intermediate mean frequency). Most of the contrast of
#' @tbl-het-alignment arrives that way. Of the aligned minus anti-aligned difference in total,
#' `r fmt(al$total[al$scenario == "aligned"] - al$total[al$scenario == "anti-aligned"], 1)`,
#' the shared term supplies
#' `r fmt(al$shared[al$scenario == "aligned"] - al$shared[al$scenario == "anti-aligned"], 1)`
#' and the divergence term, the only one in which $\mathrm{cov}(d, y^2)$ appears,
#' `r fmt(al$divergence[al$scenario == "aligned"] - al$divergence[al$scenario == "anti-aligned"], 1)`.
#' 
#' The channel can be separated. Permute $d$ only *within* groups of loci that share
#' a value of the shared weight $2\bar p(1 - \bar p)$. The shared term is then
#' invariant by construction -- exactly, not approximately -- and whatever moves is
#' the divergence channel alone (@tbl-het-alignment-stratified):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-alignment-stratified
#| tbl-cap: "The aligned and anti-aligned placements of @tbl-het-alignment repeated with $d$ permuted only within groups of loci sharing the same shared weight $2\\bar p(1 - \\bar p)$, so the shared term is identical in both rows by construction. Sums over loci, in the trait units of the $d_k$."
hz  <- 2 * ((pA + pB) / 2) * (1 - (pA + pB) / 2)
grp <- split(seq_len(ctx$m), round(hz, 9))
strat <- function(dec) {
  v <- numeric(ctx$m)
  for (i in grp) v[i[order(y2[i])]] <- sort(d[i], decreasing = dec)
  v
}
st <- do.call(rbind, lapply(c(aligned = FALSE, `anti-aligned` = TRUE), function(dec)
  as.data.frame(as.list(heterosis_partition(pA, pB, strat(dec))))))
stopifnot(isTRUE(all.equal(st$shared[1], st$shared[2])), cor(y2, hz) > 0)
fmt(st, 4)

#' 
#' The groups are the distinct values of the shared weight: there are
#' `r length(grp)` of them, because pool frequencies computed from
#' `r book_cfg$n_pool_A` lines are multiples of $1/`r book_cfg$n_pool_A`$, so $\bar p$
#' takes at most `r 2 * book_cfg$n_pool_A + 1` values and $2\bar p(1 - \bar p)$, which is
#' symmetric about $\bar p = 1/2$, at most `r book_cfg$n_pool_A + 1`; with continuous
#' frequencies every locus would be its own group and the construction would return $d$
#' unchanged. The shared column is identical to the digit; the divergence term still moves by
#' a factor of `r round(st$divergence[1] / st$divergence[2], 1)`, and the total of
#' the aligned row is `r round(100 * (st$total[1] / st$total[2] - 1))` % above that
#' of the anti-aligned row, against
#' `r round(100 * (max(al$total) / min(al$total) - 1))` % in
#' @tbl-het-alignment. The channel through $\mathrm{cov}(d, y^2)$ survives the
#' control; most of the three-placement contrast does not come through it.
#' 
#' Nor does $\mathrm{cov}(d, y^2)$ alone fix, or order, expected heterosis at fixed
#' pools. Per locus the expected F1 heterozygosity is the bracket of
#' @eq-het-expected, which by @eq-het-split is $2\bar p_k\bar q_k + y_k^2/2$, so
#' $\mathbb{E}[H] = m\,\big[\bar d\,\overline{(2\bar p\bar q + y^2/2)} +
#' \mathrm{cov}(d,\, 2\bar p\bar q + y^2/2)\big]$
#' (means over loci, divisor $m$). Over placements of a fixed multiset of $d_k$ at
#' fixed frequencies, expected heterosis is therefore ordered by
#' $\mathrm{cov}(d,\, 2\bar p\bar q + y^2/2) = \mathrm{cov}(d,\, 2\bar p\bar q) +
#' \mathrm{cov}(d, y^2)/2$:
#' two placements with equal $\mathrm{cov}(d, y^2)$ differ in total whenever their
#' other covariance differs, and the largest total over all placements is obtained by
#' sorting $d$ on the per-locus expected F1 heterozygosity
#' $2\bar p_k\bar q_k + y_k^2/2$ (rearrangement inequality), which is not the rule
#' of the `aligned` row. @tbl-het-alignment-cov shows both on the same pools and the
#' same multiset of $d_k$:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-alignment-cov
#| tbl-cap: "Placements of the same dominance effects at the same pool frequencies, ordered by total expected heterosis: the three of @tbl-het-alignment; $d$ sorted on the per-locus expected F1 heterozygosity $2\\bar p_k\\bar q_k + y_k^2/2$ (@eq-het-split) in the same (`max on F1 het`) and in the opposite order (`min on F1 het`); and the drawn $d$ permuted only within loci of equal $y^2$, to the smallest and the largest shared term (`equal y2, low` and `high`). In the sorted placements, ties in the sorting key are broken by locus order. `cov_d_y2`, `cov_d_F1het`: covariances over loci, divisor $m$, of $d$ with $y^2$ and with that heterozygosity. Shared, divergence, total: sums over loci, in the trait units of the $d_k$."
cov_m <- function(x, y) mean((x - mean(x)) * (y - mean(y)))
het_f1  <- pA + pB - 2 * pA * pB
# largest d on largest `key` (dec = FALSE); `key` is rounded so that equal values
# tie, and ties are broken by `tie`
place <- function(key, dec = FALSE, tie = seq_along(key)) {
  v <- numeric(ctx$m); v[order(round(key, 9), tie)] <- sort(d, decreasing = dec); v
}
within_y2 <- function(dec) {
  v <- numeric(ctx$m)
  for (i in split(seq_len(ctx$m), round(y2, 9))) v[i[order(hz[i])]] <- sort(d[i], decreasing = dec)
  v
}
sc <- c(scen, list(`max on F1 het` = place(het_f1), `min on F1 het` = place(het_f1, TRUE),
                   `equal y2, low` = within_y2(TRUE), `equal y2, high` = within_y2(FALSE)))
ac <- do.call(rbind, lapply(sc, function(v) data.frame(
  cov_d_y2 = cov_m(v, y2), cov_d_F1het = cov_m(v, het_f1), cov_d_shared = cov_m(v, hz),
  as.list(heterosis_partition(pA, pB, v)))))
eq <- ac[c("independent", "equal y2, low", "equal y2, high"), ]
stopifnot(
  isTRUE(all.equal(het_f1, hz + y2 / 2)),
  isTRUE(all.equal(ac$total, ctx$m * (mean(d) * mean(het_f1) + ac$cov_d_F1het))),
  isTRUE(all.equal(ac$cov_d_F1het, ac$cov_d_shared + ac$cov_d_y2 / 2)),
  identical(order(ac$total), order(ac$cov_d_F1het)),
  isTRUE(all.equal(eq$cov_d_y2, rep(eq$cov_d_y2[1], 3))),
  isTRUE(all.equal(eq$divergence, rep(eq$divergence[1], 3))),
  diff(eq[2:3, "total"]) > 0,
  ac["max on F1 het", "total"] >= max(ac$total), ac["min on F1 het", "total"] <= min(ac$total),
  ac["aligned", "cov_d_y2"] >= max(ac$cov_d_y2),
  ac["max on F1 het", "total"] > ac["aligned", "total"],
  al$shared[3] - al$shared[1] > al$divergence[3] - al$divergence[1])   # "most of"
# `aligned` and `anti-aligned` are not unique: y2 is heavily tied. Under either
# rule the total is linear in d within a tie group, with weights hz, so each rule
# is smallest and largest when d is sorted on hz within the groups, against and
# along hz (rearrangement inequality).
tot_y2 <- function(dec, tie) heterosis_expected(pA, pB, place(y2, dec, tie))
al_rng <- c(tot_y2(FALSE, -hz), tot_y2(FALSE, hz))    # aligned: smallest, largest
an_rng <- c(tot_y2(TRUE, hz), tot_y2(TRUE, -hz))      # anti-aligned: smallest, largest
tie_ratio <- c(al_rng[1] / an_rng[2], al_rng[2] / an_rng[1])
tab_ratio <- max(al$total) / min(al$total)            # ties by locus order
stopifnot(tie_ratio[1] <= tab_ratio, tab_ratio <= tie_ratio[2],
          st$total[1] / st$total[2] - 1 < (tab_ratio - 1) / 2,   # "most of ... not"
          ac["max on F1 het", "cov_d_y2"] < ac["aligned", "cov_d_y2"])
ac <- ac[order(ac$total), c("cov_d_y2", "cov_d_F1het", "shared", "divergence", "total")]
fmt(ac, 4)

#' 
#' At identical $\mathrm{cov}(d, y^2)$ and divergence term, the two `equal y2` rows
#' run in total from `r fmt(ac["equal y2, low", "total"], 1)` to
#' `r fmt(ac["equal y2, high", "total"], 1)`; and `max on F1 het` exceeds `aligned`
#' with a smaller $\mathrm{cov}(d, y^2)$. The extremes over all placements are the two
#' sorts on the per-locus expected F1 heterozygosity.
#' 
#' The `aligned` and `anti-aligned` rows are not unique either. $y^2$ takes
#' `r length(unique(round(y2, 9)))` distinct values over `r ctx$m` loci, and each of
#' the two rules leaves free which locus of a group tied in $y^2$ receives which of
#' the $d_k$ assigned to that group; @tbl-het-alignment breaks the ties by locus
#' order. Within a group the divergence term is the same for every such choice and
#' the total is linear in the $d_k$ with weights $2\bar p_k(1 - \bar p_k)$, so over
#' all placements satisfying a rule its smallest and largest totals are obtained by
#' sorting $d$ on that weight within each group. The ratio of an `aligned` to an
#' `anti-aligned` total then runs, over all pairs of such placements, from
#' `r sprintf("%.2f", min(tie_ratio))` to `r sprintf("%.2f", max(tie_ratio))`.
#' 
#' ## Reading the S1 panel {#sec-heterosis-s1-panel}
#' 
#' @sec-stages logs the whole `s1_monitor()` panel every cycle, which includes
#' `mean_sq_delta_p`, `mean_abs_delta_p` and `frac_opposite_fixed`; it asks the
#' reader to watch `mean_sq_delta_p` as the divergence term of heterosis at
#' $d_k \equiv 1$ and reports that `frac_opposite_fixed` barely discriminates. This
#' section states what each of the three columns carries about that term.
#' 
#' `mean_sq_delta_p` is not a proxy at all. It is $\overline{y^2}$, so half of it is
#' the unweighted divergence term $GD_{BS}$, exactly (@tbl-het-msdp):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-msdp
#| tbl-cap: "Half the mean of `mean_sq_delta_p` and the mean divergence term over the six rows of @tbl-het-sweep, per locus at $d_k \\equiv 1$; the two agree row by row."
stopifnot(isTRUE(all.equal(sw$mean_sq_delta_p / 2, sw$divergence)),
          sw$mean_abs_delta_p^2 <= sw$mean_sq_delta_p,        # Jensen
          sw$mean_sq_delta_p <= sw$mean_abs_delta_p,          # |y| <= 1
          diff(sw$mean_sq_delta_p) > 0)                       # this draw
kv(c(half_mean_sq = mean(sw$mean_sq_delta_p) / 2,
     divergence   = mean(sw$divergence)), 6)

#' 
#' What it cannot carry is the weighting by $d$, which is the point of
#' @sec-heterosis-alignment; the frequency half of the divergence term it reports without loss.
#' 
#' `mean_abs_delta_p` is $\overline{|y|}$. It is not a function of
#' $\overline{y^2}$ and does not determine the divergence term; since $|y| \le 1$ it
#' brackets it, $\overline{|y|}^{\,2} \le \overline{y^2} \le \overline{|y|}$.
#' 
#' `frac_opposite_fixed` is a different matter (its column in @tbl-het-sweep). It is
#' the share of markers at which one pool's frequency is above
#' `r formals(pool_complementarity)[["thr"]]` and the other's
#' below `r 1 - formals(pool_complementarity)[["thr"]]` (the default threshold of
#' `pool_complementarity()`). In this draw (pool
#' seed 5) it is exactly zero up to `fst = 0.10` -- not one marker in
#' `r book_cfg$m` qualifies -- and it first exceeds 1 % of markers at
#' `fst` = `r sw$fst[which(sw$frac_opposite_fixed > 0.01)[1]]`, near the top of
#' the sweep. Zero at those grid points is not guaranteed in other draws: it holds in
#' `r n_opp0` of the `r length(per_seed)` pool seeds of @tbl-het-sweep-replicates.
#' Counted over all `r length(per_seed)` seeds, the first grid point above 1 % is
#' `r first_txt` seeds. The column counts *near-fixed* opposite loci only, and
#' discards the divergence carried by smaller frequency differences.
#' 
#' **Watch `mean_sq_delta_p`.** It is exact for the unweighted divergence term and
#' rises at every step of this one-draw sweep, as it does in `r n_msdp` of the
#' `r length(per_seed)` seeds of @tbl-het-sweep-replicates. `pool_complementarity()` and
#' `s1_monitor()` return it.
#' 
#' ## General and specific combining ability {#sec-heterosis-gca-sca}
#' 
#' Everything so far has been about $\mathbb{E}[H]$. Now the spread.
#' 
#' The same expansion that produced the shared/divergence split produces the
#' combining-ability decomposition, with no new machinery and no model fitting. Let
#' $u_{ik} \in \{0, 1\}$ be the genotype of pool-A line $i$ at locus $k$ and
#' $v_{jk}$ that of pool-B line $j$, and write each as its pool frequency plus a
#' deviation, $u = p_A + \delta u$ and $v = p_B + \delta v$. The per-locus
#' heterozygosity of the cross, $u + v - 2uv$, expands to
#' 
#' $$u + v - 2uv = \underbrace{p_A + p_B - 2p_Ap_B}_{\text{mean}}
#'   + \underbrace{(1 - 2p_B)\,\delta u}_{\text{parent A}}
#'   + \underbrace{(1 - 2p_A)\,\delta v}_{\text{parent B}}
#'   - \underbrace{2\,\delta u\, \delta v}_{\text{both}}$$ {#eq-het-expansion}
#' 
#' Four terms: one constant, one linear in each parent, one bilinear. Weight by $d_k$,
#' sum over loci, and a decomposition of the form of the classical one into general
#' and specific combining ability [@sprague1942; @griffing1956] falls out,
#' 
#' $$H_{ij} = \mu + g^A_i + g^B_j + s_{ij}$$ {#eq-het-gca-sca}
#' 
#' with
#' 
#' $$g^A_i = \sum_k d_k (1 - 2p_{Bk})\,\delta u_{ik}, \qquad
#'   s_{ij} = -2 \sum_k d_k\, \delta u_{ik}\, \delta v_{jk}$$ {#eq-het-gca-sca-terms}
#' 
#' and $g^B_j$ symmetrically.
#' 
#' **What these symbols denote.** $\mu$, $g^A_i$, $g^B_j$ and $s_{ij}$ are used here
#' for the decomposition (@eq-het-gca-sca) of the mid-parent heterosis $H_{ij}$
#' (@eq-het-value), not of
#' the cross mean $\bar y_{ij}$ of @eq-hp-gca-sca (the model for a factorial between
#' two sets of lines, the North Carolina Design II, attributed to @comstock1948 (an attribution not verified for this book), as in
#' @sec-hybrid-programme). For the cross mean, with additive
#' effects $a_k$ and no epistasis, the GCA of pool-A line $i$ is
#' $\sum_k [a_k + d_k(1 - 2\bar v_k)]\,\delta u_{ik}$ (@eq-mating-gca), with
#' $\bar v_k$ the frequency of the reference allele among the *testers* and
#' $\delta u_{ik}$ centred over the candidate lines of the factorial. In this
#' section the testers are all the lines of pool B and the candidates all those of
#' pool A, so $\bar v_k = p_{Bk}$ and the centring is on $p_{Ak}$. The
#' $g^A_i$ of @eq-het-gca-sca-terms is then the **dominance part** of that GCA, with
#' the additive part $\sum_k a_k\,\delta u_{ik}$ -- which cancels from $H_{ij}$ --
#' removed; $s_{ij}$ is the same object in both. Where the two have to be told apart,
#' this book writes **GCA for heterosis** for the term of this section and GCA,
#' unqualified, for the term of @eq-hp-gca-sca. The concept of combining ability is
#' that of @sprague1942 and @griffing1956.
#' 
#' What is linear in one parent is general combining
#' ability: it is carried into every cross that parent enters. What is bilinear
#' depends on *which two* lines met, and is specific combining ability. Because the
#' deviations are taken from each pool's own line frequencies they sum to zero over
#' that pool's lines, which is what makes the three components mean zero and
#' mutually orthogonal. `heterosis_gca_sca()` is @eq-het-expansion weighted by $d_k$ and nothing more:
#' 
## -----------------------------------------------------------------------------
cat(deparse(heterosis_gca_sca), sep = "\n")

#' 
#' It reconstructs every hybrid in the factorial exactly, and all three components
#' are mean zero (@tbl-het-gca-sca-check):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-gca-sca-check
#| tbl-cap: "Reconstruction of the heterosis of every hybrid of the full factorial by `heterosis_gca_sca()` (@eq-het-gca-sca): largest absolute residual, $|\\mu - \\bar H|$ (`mu_vs_mean`), and the means of the pool-A GCA and of the SCA components, in the trait units of the $d_k$."
cs <- heterosis_gca_sca(U, V, d)
H  <- heterosis_value(ctx$X, d)
ia <- ctx$ped$a
ib <- ctx$ped$b - nA
tol_H <- 1e-9 * max(abs(H))                  # relative to the scale of H
recon_gap <- max(abs(H - (cs$mu + cs$gca_A[ia] + cs$gca_B[ib] + cs$sca[cbind(ia, ib)])))
stopifnot(recon_gap < tol_H, abs(cs$mu - mean(H)) < tol_H,
          abs(mean(cs$gca_A)) < tol_H, abs(mean(cs$gca_B)) < tol_H,
          abs(mean(cs$sca)) < tol_H,
          abs(rowMeans(cs$sca)) < tol_H, abs(colMeans(cs$sca)) < tol_H)
kv(c(max_residual = max(abs(H - (cs$mu + cs$gca_A[ia] + cs$gca_B[ib] +
                                 cs$sca[cbind(ia, ib)]))),
     mu_vs_mean   = abs(cs$mu - mean(H)),
     mean_gca_A   = mean(cs$gca_A), mean_sca = mean(cs$sca)), sig = TRUE)

#' 
#' This is not a decomposition that resembles the two-way analysis of variance. It
#' *is* the two-way analysis of variance: $\mu$, $g^A$ and $g^B$ are the grand mean
#' and the row and column effects of the $H_{ij}$ table, and $s_{ij}$ is the
#' interaction residual of the additive fit, to machine precision (@tbl-het-lm-gap):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-lm-gap
#| tbl-cap: "Largest absolute difference between the residuals of `lm(H ~ factor(ia) + factor(ib))` and the SCA matrix of `heterosis_gca_sca()`, over the full factorial, in the trait units of the $d_k$."
lm_gap <- max(abs(resid(lm(H ~ factor(ia) + factor(ib))) - cs$sca[cbind(ia, ib)]))
stopifnot(lm_gap < tol_H)
kv(c(max_abs_difference = lm_gap), sig = TRUE)


#' 
#' Both are asserted: the reconstruction residual is `r fmt_sci(recon_gap)` and the
#' `lm()` gap `r fmt_sci(lm_gap)`, against a tolerance of `r fmt_sci(tol_H)`
#' (`1e-9` times the largest $|H_{ij}|$, `r fmt(max(abs(H)), 1)`).
#' 
#' The tester-based schemes of the book (@sec-hp-cycle) evaluate candidates by their
#' cross performance against a sample of the other pool. @sec-hp-cycle reports that
#' @kadoumi2025 trace the scheme to @hull1945 and cite @comstock1949 for its
#' outcome. The title of @comstock1949 states that its procedure was designed
#' "to make maximum use of both general and specific combining ability", and this
#' chapter reports nothing of that paper beyond its title. The algebra of @eq-het-gca-sca-terms says
#' what each component is made of, and @sec-heterosis-gca-average works out, as the
#' book's own derivation, what a tester-based mean of $H$ carries.
#' 
#' ### GCA is an average effect in the other pool's background {#sec-heterosis-gca-average}
#' 
#' Look at the weight on $\delta u$: it is $d_k(1 - 2p_{Bk})$, and $1 - 2p_B$ is
#' $q_B - p_B$. That is the frequency factor of the classical average effect of a
#' gene substitution, $a + d\,(q - p)$ [@falconer1996, Ch. 7], with two differences:
#' the additive part $a$ is absent, because it belongs to the parental mean and not
#' to $H$, and the frequencies are **pool B's**, not pool A's.
#' 
#' This is the whole reason combining ability is not a property of a line. A pool-A
#' line's alleles are always substituted into a pool-B background, so its general
#' combining ability for heterosis is a dominance effect *evaluated at the tester
#' pool's frequencies*. Change the tester pool and every number changes. Two limits
#' follow immediately:
#' 
#' - A locus at which the tester pool sits at $p_B = 0.5$ contributes **exactly
#'   zero** to $g^A$, whatever $\delta u_{ik}$ is. It still contributes to $g^B$,
#'   through $(1 - 2p_A)\,\delta v_{jk}$, and to $s_{ij}$; what it cannot do is
#'   discriminate between pool-A parents.
#' - A locus at which the tester pool is fixed, $p_B \in \{0, 1\}$, has
#'   $\delta v \equiv 0$, so it contributes $\pm d_k\,\delta u_{ik}$ to $g^A$ and
#'   nothing to either $g^B$ or $s_{ij}$. The contribution of that locus to a cross
#'   is then predictable from the pool-A parent by itself.
#' 
#' Between those two limits sits every real programme, and @sec-heterosis-relocation
#' is about which limit divergence pushes it towards.
#' 
#' **What a tester-based mean of $H$ carries (the book's own derivation).** The
#' following is algebra in this chapter's model -- fully inbred candidates (the first premise of @sec-heterosis-premises),
#' $H_{ij} = \mu + g^A_i + g^B_j + s_{ij}$ -- and not a report of what any published
#' scheme does or selects on; whether the procedure of @comstock1949 works on lines or
#' on heterozygous plants, this chapter does not say, and @eq-het-gca-sca is
#' derived for lines only. Evaluate each pool-A candidate by the mean of its $H_{ij}$
#' over a set $T$ of pool-B testers, $|T|$ in number. Because the deviations sum to
#' zero over the pool, that mean is, over **all** $n_B$ testers, exactly
#' $\mu + g^A_i$: $s_{ij}$ averages out and $g^A_i$ is the whole of what
#' distinguishes candidates. Over a **sample** of $|T| < n_B$ testers it is
#' $\mu + g^A_i + \bar g^B_T + \bar s_{i\cdot T}$, where $\bar g^B_T$ is the same
#' for every candidate (it moves the level, not the ranking) and
#' $\bar s_{i\cdot T}$, the mean of $|T|$ specific deviations, stays in the ranking:
#' its expectation over random tester sets is zero, but in a given set it differs
#' among candidates. The candidate-dependent part is
#' $g^A_i + \bar s_{i\cdot T} = \sum_k d_k (1 - 2\bar v_k)\,\delta u_{ik}$, with
#' $\bar v_k$ the frequency among the testers of $T$ (substitute
#' $\bar s_{i\cdot T} = -2\sum_k d_k\,\delta u_{ik}(\bar v_k - p_{Bk})$): the
#' dominance part of the GCA against that tester set. The effect of
#' $\bar s_{i\cdot T}$ on the ranking is what @eq-het-rho-k measures in
#' @sec-heterosis-step6, so "averaging over testers removes $s_{ij}$" is exact
#' for the complete tester set and in expectation otherwise. Both forms are checked
#' on three testers and on all of them:
#' 
## -----------------------------------------------------------------------------
#| label: chk-het-tester-set
Hm <- matrix(H, nA, book_cfg$n_pool_B)          # rows = pool A, columns = pool B
for (Tset in list(1:3, seq_len(book_cfg$n_pool_B))) {
  vT <- colMeans(V[Tset, , drop = FALSE])       # frequencies among the testers
  g_s <- cs$gca_A + rowMeans(cs$sca[, Tset, drop = FALSE])
  stopifnot(
    isTRUE(all.equal(unname(g_s), unname(drop(sweep(U, 2, pA) %*% (d * (1 - 2 * vT)))))),
    isTRUE(all.equal(unname(rowMeans(Hm[, Tset, drop = FALSE])),
                     unname(cs$mu + mean(cs$gca_B[Tset]) + g_s))))
}
stopifnot(abs(rowMeans(cs$sca)) < tol_H)        # complete set: s averages out

#' 
#' Two further limits. First, cross performance is a genotypic value, not a
#' mid-parent difference, so a testcross mean also carries the candidate's own
#' additive contribution -- the part that cancelled out of $H$ in the mid-parent
#' derivation (@eq-het-value) and is not in this decomposition at all. When the
#' testers are all the lines of pool B, the row effect of the testcross means is the
#' sum of that additive part and the GCA for heterosis, and that sum is the GCA of
#' @eq-hp-gca-sca; over a tester set $T$ the dominance part is taken at the testers'
#' $\bar v_k$ instead of $p_{Bk}$ (@eq-mating-gca). Second, $g^A_i$ is defined against the
#' frequencies $p_B$ of the tester pool. In a recurrent scheme the tester pool is itself
#' changed by selection from one cycle to the next, so the $g^A_i$ of a candidate in
#' one cycle is not the quantity it has in the next, and this derivation is
#' per cycle.
#' 
#' ### SCA is minus twice a weighted parental inner product
#' 
#' The bilinear term is $s_{ij} = -2\sum_k d_k\,\delta u_{ik}\,\delta v_{jk}$: minus
#' twice the $d$-weighted inner product of the two parents' *centred* genotypes. It
#' is not a covariance over loci: the centring is over the lines of a pool at each
#' locus, so a line's mean deviation over loci need not be zero. For $d_k > 0$, two
#' parents that deviate from
#' their pools in the same direction have a positive inner product and therefore a
#' **negative** SCA.
#' 
#' Read in words: two parents that resemble each other -- after removing what is
#' typical of each pool -- cross badly, and the resemblance that counts is weighted
#' by $d$, not by marker count. Similarity enters negatively throughout this chapter
#' -- $1 - \theta_{AB}$, $d\,m\,(1 - f^L_{ij})$ -- but everywhere else it is
#' similarity measured against a fixed base. Here it is measured against each pool's
#' own mean, which is what makes the term specific to a *pair* rather than a
#' property either parent carries into all its crosses.
#' 
#' It is also @sec-heterosis-distance again. Since $\mu$, $g^A$ and $g^B$ are the
#' grand, row and column means of the $H_{ij}$ table, $s_{ij}$ is the double-centred
#' $H$ matrix. Under flat $d$, $H_{ij} = d\,m\,(1 - f^L_{ij})$, and double-centring
#' annihilates the constant and flips the sign of what remains (@eq-het-sca-dc, checked in @tbl-het-sca-dc):
#' 
#' $$s_{ij} = -\,d\,m \cdot \mathrm{DC}\big(f^L\big)_{ij},$$ {#eq-het-sca-dc}
#' 
#' with $\mathrm{DC}(f^L)_{ij} = f^L_{ij} - \bar f^L_{i\cdot} - \bar f^L_{\cdot j} + \bar
#' f^L_{\cdot\cdot}$ over the $A \times B$ block (row, column and grand means).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-sca-dc
#| tbl-cap: "Largest absolute difference between the SCA matrix under flat dominance and $-m \\mathrm{DC}(f^L)$ over the $A \\times B$ block (@eq-het-sca-dc), in the trait units of the $d_k$."

s_flat <- heterosis_gca_sca(U, V, rep(1, ctx$m))$sca
fAB    <- fL[seq_len(nA), nA + seq_len(book_cfg$n_pool_B)]
DC_fAB <- fAB - outer(rowMeans(fAB), colMeans(fAB), "+") + mean(fAB)
stopifnot(isTRUE(all.equal(s_flat, -ctx$m * DC_fAB, check.attributes = FALSE)))
kv(c(max_residual = max(abs(s_flat + ctx$m * DC_fAB))), sig = TRUE)

#' 
#' The factor $-dm$ is not cosmetic:
#' $s_{ij}$ is on the trait scale and $f^L$ is a probability, and the minus is the
#' same minus as in $-2\sum_k d_k \delta u\, \delta v$ -- more coancestry than the
#' two margins predict means *less* SCA. So flat $d$ is a sufficient condition for
#' the coancestry kernel to determine SCA, as it is for heterosis, up to that
#' constant; with a $d$ that varies across the loci at which parents differ the
#' kernel in general no longer does.
#' 
#' ### The variance components
#' 
#' Because the three components are orthogonal, the variance of heterosis over the
#' factorial splits with them. Under the sampling model of the simulation -- each
#' line's genotype an independent Bernoulli($p_{Ak}$) draw at every locus, so
#' unrelated lines and linkage equilibrium within each pool -- each piece has a
#' closed form in the pool frequencies, compared with the observed variances in
#' @tbl-het-var-components:
#' 
#' $$\sigma^2_{GCA_A} = \sum_k d_k^2\,(1 - 2p_{Bk})^2\,p_{Ak}q_{Ak},
#' \qquad
#' \sigma^2_{SCA} = 4 \sum_k d_k^2\,p_{Ak}q_{Ak}\,p_{Bk}q_{Bk}$$ {#eq-het-var-components}
#' 
#' with $\sigma^2_{GCA_B}$ symmetrically. Per locus these are Eqs. 1 and 2 of
#' @reif2007 with $a = 0$ (their additive variance is
#' $\sigma^2_{GCA_A} + \sigma^2_{GCA_B}$, their dominance variance
#' $\sigma^2_{SCA}$), attributed there to earlier work by Griffing and by Schnell,
#' neither read for this book; the sum over loci is under the linkage equilibrium
#' just declared.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-var-components
#| tbl-cap: "Variance over the full factorial of each combining-ability component of heterosis (@eq-het-gca-sca), observed (divisor $n$) against the closed forms of @eq-het-var-components evaluated at the sample pool frequencies, in squared trait units (those of $d_k^2$). GCA rows: over the 25 lines of a pool; SCA row: over the 625 crosses. One realisation of the pools (25 + 25 inbred lines, 2000 markers) and of $d$ (seed 4)."
qa <- pA * (1 - pA)
qb <- pB * (1 - pB)
pvar <- function(x) mean((x - mean(x))^2)   # divisor n, as in the closed forms
# orthogonality on the complete factorial: the variance of H splits exactly
stopifnot(isTRUE(all.equal(pvar(H), pvar(cs$gca_A) + pvar(cs$gca_B) +
                                    pvar(as.vector(cs$sca)))))
fmt(data.frame(
  component = c("GCA_A", "GCA_B", "SCA"),
  observed  = c(pvar(cs$gca_A), pvar(cs$gca_B), pvar(as.vector(cs$sca))),
  closed_form = c(sum(d^2 * (1 - 2 * pB)^2 * qa),
                  sum(d^2 * (1 - 2 * pA)^2 * qb),
                  4 * sum(d^2 * qa * qb))), 2)

#' 
#' The closed forms of @eq-het-var-components take the sample frequencies as the pool frequencies; the observed
#' column is one realisation of them, computed with divisor $n$ (a population
#' variance over the lines), which is the divisor the closed forms carry. The GCA rows are variances over
#' `r book_cfg$n_pool_A` lines, whose relative standard deviation is about
#' $\sqrt{2/n} \approx$ `r round(100 * sqrt(2 / book_cfg$n_pool_A))` %: one standard
#' deviation of the statistic, not a tolerance, and the deviations of the observed
#' variances from the closed forms for these lines are in the last row of
#' @tbl-het-step7-recycled. That figure belongs to the independent-Bernoulli
#' sampling model declared for @eq-het-var-components, not to the statistic: it is the
#' sampling error of a variance over $n$ *independent* observations, and a recycled
#' pool has no such $n$. @sec-heterosis-step7 measures how the dispersion of that
#' deviation changes once the lines are related.
#' 
#' Note what each one requires. $\sigma^2_{SCA}$ carries $p_Aq_A\,p_Bq_B$: it needs
#' **both** pools to be polymorphic. Fix either pool at a locus and that locus
#' contributes no specific combining ability at all, whatever its $d_k$. Within-pool
#' diversity, which the budget on $\alpha$ does not isolate (@tbl-keystone), is the
#' raw material of SCA.
#' 
#' ## Divergence destroys SCA faster than it builds GCA {#sec-heterosis-relocation}
#' 
#' Put the two closed forms of @eq-het-var-components next to the drift argument of @sec-heterosis-flat and
#' the variance tells a different story from the mean. The expected mean was flat; the
#' variance is not, and it does not merely change shape.
#' 
#' Under Balding-Nichols, $\mathbb{E}[p_Aq_A] = p^{*}(1-p^{*})(1 - F_{BN})$ and
#' $\mathbb{E}[(1 - 2p_B)^2] = (1-2p^{*})^2 + 4F_{BN}\,p^{*}(1-p^{*})$, and $p_A$ and $p_B$ are
#' independent given the ancestral $p^{*}$ (@eq-balding-nichols, stated later, in @sec-simulating-crosses). Per locus, in expectation over the draw,
#' 
#' $$\begin{aligned}
#' \mathbb{E}\big[\sigma^2_{SCA,k}\big] &= 4d_k^2\,p^{*2}(1-p^{*})^2\,(1 - F_{BN})^2, \\
#' \mathbb{E}\big[\sigma^2_{GCA_A,k}\big] &= d_k^2\,p^{*}(1-p^{*})\,(1 - F_{BN})
#'   \left[(1-2p^{*})^2 + 4F_{BN}\,p^{*}(1-p^{*})\right]
#' \end{aligned}$$ {#eq-het-var-bn}
#' 
#' The chunk checks both against numerical integration over the Beta densities, over
#' the range of $F_{BN}$ of the sweep, and checks the expected total of the three
#' components used in the reading of
#' @tbl-het-relocation.
#' 
## -----------------------------------------------------------------------------
#| label: chk-het-var-bn
# E[sigma2_SCA] and E[sigma2_GCA_A] of one locus with d = 1
E_var <- function(p, Fbn) {
  w <- p * (1 - p); u <- 1 - Fbn
  list(sca = 4 * w^2 * u^2, gca = w * u * ((1 - 2 * p)^2 + 4 * Fbn * w))
}
beta_gap <- function(p, Fbn) {          # slow oracle: integrate over Beta(a, b)
  E <- function(g) integrate(function(x)
    g(x) * dbeta(x, p * (1 - Fbn) / Fbn, (1 - p) * (1 - Fbn) / Fbn),
    0, 1, rel.tol = 1e-10, subdivisions = 1000)$value
  Epq <- E(function(x) x * (1 - x))
  max(abs(4 * Epq^2 / E_var(p, Fbn)$sca - 1),
      abs(E(function(x) (1 - 2 * x)^2) * Epq / E_var(p, Fbn)$gca - 1))
}
bn_grid <- expand.grid(p = c(0.1, 0.3, 0.5, 0.8), Fbn = c(0.02, 0.10, 0.20, 0.45))
stopifnot(mapply(beta_gap, bn_grid$p, bn_grid$Fbn) < 1e-6)
# total = GCA_A + GCA_B + SCA (both pools share p* and F_BN): identity, and
# non-increasing in F_BN
pf <- expand.grid(Fbn = seq(0, 1, 0.01), p = seq(0.01, 0.99, 0.01))
ev <- E_var(pf$p, pf$Fbn)
wu <- pf$p * (1 - pf$p) * (1 - pf$Fbn)
tot_bn <- 2 * ev$gca + ev$sca
stopifnot(isTRUE(all.equal(tot_bn, 2 * wu * (1 - 2 * pf$p * (1 - pf$p) * (1 - pf$Fbn)))),
          unlist(tapply(tot_bn, pf$p, diff)) <= 1e-15)

#' 
#' Read the two expressions before reading the sweep, because they already say what
#' it will show.
#' 
#' Both carry the erosion factor $(1 - F_{BN})$, and both are **zero at
#' $F_{BN} = 1$**: a pool fixed at every locus has no two lines that differ, so it
#' has no combining-ability variance of either kind. Divergence therefore cannot
#' transfer variance from one component to the other indefinitely; it destroys both
#' in the limit. SCA carries the factor twice, because it needs both pools
#' polymorphic at the same locus. GCA carries it once, multiplied by the tester
#' factor $(1 - 2p_B)^2$, whose expectation *grows* with $F_{BN}$.
#' 
#' The two expressions therefore behave differently in $F_{BN}$. The SCA expression
#' is convex and decreasing on $[0, 1]$: it is a positive constant times
#' $(1 - F_{BN})^2$, so it only ever falls. The GCA expression is a *concave*
#' parabola, its $F_{BN}^2$ coefficient being $-4d_k^2p^{*2}_k(1-p^{*}_k)^2$, and
#' differentiating it gives the only turnover in this section. GCA variance rises
#' from $F_{BN} = 0$ at a locus if and only if $8p^{*}(1-p^{*}) > 1$, that is
#' $\tfrac12(1 - 1/\sqrt2) < p^{*} < \tfrac12(1 + 1/\sqrt2)$, and turns over at
#' 
#' $$F^\star_k = \frac{8p^{*}_k(1-p^{*}_k) - 1}{8p^{*}_k(1-p^{*}_k)},$$ {#eq-het-gca-peak}
#' 
#' which is negative outside that interval -- at such loci GCA variance falls from
#' the start. A sum of concave parabolas is a concave parabola, and its maximum
#' works out to the $d_k^2\,(p^{*}_kq^{*}_k)^2$-weighted mean of the $F^\star_k$. Whether
#' that mean lands inside $[0, 1]$ is a property of the ancestral frequency
#' distribution, not a theorem: pools founded mostly at extreme frequencies would
#' put it below zero and GCA variance would decline monotonically. Under the
#' $U(`r anc[1]`, `r anc[2]`)$ ancestral draw used here enough loci sit in the interval to place
#' it inside the range, which is why the expected GCA curve of the sweep of
#' @tbl-het-relocation has an interior peak. The weighted mean locates the peak; a
#' grid of single draws can bracket it only roughly, because the curve is flat near
#' the top (@fig-heterosis-relocation). With $d$
#' drawn independently of $p^{*}$ the weight reduces to $(p^{*}_kq^{*}_k)^2$ in expectation, and
#' $(p^{*}q^{*})^2 F^\star = p^{*}q^{*}(8p^{*}q^{*} - 1)/8$ (@tbl-het-gca-peak):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-gca-peak
#| tbl-cap: "Expected position of the peak of the GCA variance in divergence: $\\bar F^\\star$ (`expected_GCA_peak_fst`; @eq-het-gca-peak weighted by $(p^{*}_kq^{*}_k)^2$, ancestral $p^{*}$ uniform on [0.05, 0.95]) and its position on the target-$F_{BN}$ axis of the sweep after the sample-frequency offset (`on_target_axis`; 25 lines per pool). Dimensionless."

pq <- function(p) p * (1 - p)
F_peak <- integrate(function(p) pq(p) * (8 * pq(p) - 1) / 8, anc[1], anc[2])$value /
          integrate(function(p) pq(p)^2, anc[1], anc[2])$value
argmax <- function(g) optimise(g, c(0, 1), maximum = TRUE, tol = 1e-10)$maximum
# one locus: F*_k, and the turnover is inside (0, 1) exactly when 8 p q > 1
for (p in c(0.25, 0.4, 0.5))
  stopifnot(abs(argmax(function(f) E_var(p, f)$gca) - (8 * pq(p) - 1) / (8 * pq(p))) < 1e-6)
p_edge <- 0.5 * (1 + c(-1, 1) / sqrt(2))
stopifnot(isTRUE(all.equal(8 * pq(p_edge), c(1, 1))),
          diff(E_var(0.5 * p_edge[1], c(0, 1e-6))$gca) < 0)
# sum over loci with d^2 weights, and the expectation over p* with d independent
set.seed(31)
p_k <- runif(50, anc[1], anc[2]); d_k <- rgamma(50, 2, 4)
w_k <- d_k^2 * pq(p_k)^2
stopifnot(
  abs(argmax(function(f) sum(d_k^2 * E_var(p_k, f)$gca)) -
      sum(w_k * (8 * pq(p_k) - 1) / (8 * pq(p_k))) / sum(w_k)) < 1e-6,
  abs(argmax(function(f) integrate(function(p) E_var(p, f)$gca, anc[1], anc[2],
                                   rel.tol = 1e-12)$value) - F_peak) < 1e-5)
# the sweep evaluates the closed form at sample frequencies of n inbred lines,
# whose divergence from the ancestral p is F_eff = F + (1 - F)/n; on the
# target-F_BN axis the peak therefore sits at (F_peak - 1/n)/(1 - 1/n)
stopifnot(book_cfg$n_pool_A == book_cfg$n_pool_B)
n_ln <- book_cfg$n_pool_A
F_peak_axis <- (F_peak - 1 / n_ln) / (1 - 1 / n_ln)
kv(c(expected_GCA_peak_fst = F_peak, on_target_axis = F_peak_axis), 3)

#' 
#' Call this weighted mean $\bar F^\star$; here $\bar F^\star =$
#' `r round(F_peak, 3)`. It is the turnover in the divergence, from the ancestral
#' frequencies, of whatever frequencies the closed form is evaluated at. The sweep of
#' @tbl-het-relocation evaluates it at frequencies estimated from $n =$ `r book_cfg$n_pool_A`
#' inbred lines per pool. Given the ancestral $p^{*}$, such an estimate has variance
#' $p^{*}q^{*}F_{BN} + \mathbb{E}[p_{\mathrm{pool}}q_{\mathrm{pool}}]/n = p^{*}q^{*}\,[F_{BN} + (1 - F_{BN})/n]$,
#' so its divergence is $F_{\mathrm{eff}} = F_{BN} + (1 - F_{BN})/n$, not the target
#' $F_{BN}$ -- the same sampling term sized for the mean in @sec-heterosis-flat. On
#' the target-$F_{BN}$ axis of the sweep the expected peak is therefore
#' $(\bar F^\star - 1/n)/(1 - 1/n) =$ `r round(F_peak_axis, 3)`.
#' 
#' 
#' What is monotone is the ratio (@eq-het-sca-gca-ratio),
#' 
#' 
#' $$\frac{\mathbb{E}[\sigma^2_{SCA,k}]}{\mathbb{E}[\sigma^2_{GCA_A,k}]}
#'   = \frac{4p^{*}(1-p^{*})\,(1 - F_{BN})}{(1-2p^{*})^2 + 4F_{BN}\,p^{*}(1-p^{*})},$$ {#eq-het-sca-gca-ratio}
#' 
#' which falls in $F_{BN}$ at every locus (asserted on a grid of $p^{*}$ and $F_{BN}$):
#' 
## -----------------------------------------------------------------------------
#| label: chk-het-sca-gca-ratio
w1 <- pf$p * (1 - pf$p)
ratio_bn <- 4 * w1 * (1 - pf$Fbn) / ((1 - 2 * pf$p)^2 + 4 * pf$Fbn * w1)
ok <- ev$gca > 0                                  # 0/0 at F = 1 and at p = 0.5, F = 0
stopifnot(isTRUE(all.equal((ev$sca / ev$gca)[ok], ratio_bn[ok])),
          unlist(tapply(ratio_bn[is.finite(ratio_bn)], pf$p[is.finite(ratio_bn)], diff)) < 0)

#' 
#' So the defensible statement is about the
#' *share*, not about a transfer. Expected heterosis, we already know, is flat in
#' $F_{BN}$. Sweeping the pools apart -- same ancestral frequencies, fresh
#' Balding-Nichols draws at each `fst`, as in @sec-heterosis-flat -- and evaluating
#' the closed forms on the realised frequencies (@tbl-het-relocation,
#' @fig-heterosis-relocation):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-relocation
#| tbl-cap: "Closed-form variances of heterosis over the factorial (@eq-het-var-components) along a neutral sweep on the grid of @tbl-het-sweep with `fst` = 0.15 added, evaluated at the realised pool frequencies of each draw, in squared trait units (those of $d_k^2$). `var_GCA`: sum of both pools' GCA variances; `var_SCA`: SCA variance; `frac_SCA`: SCA share of their sum; `mean_H`: expected heterosis of the pool pair for the same $d$ (@eq-het-expected; sum over loci, trait units); `rel_cov`: realised $\\mathrm{cov}(d, y^2)$ (divisor $m$) over $\\bar d \\overline{y^2}$, dimensionless. One draw per row (seed 5 for the pools, seed 4 for $d$), no replication; summaries over pool seeds 1 to 20 are given in the text."
grid_fst <- c(0.02, 0.05, 0.10, 0.15, 0.20, 0.30, 0.45)
reloc <- function(fst, seed = 5) {              # pool seed 5: the one-draw sweep
  cf <- modifyList(book_cfg, list(fst = fst, seed = seed))
  Pf <- pool_freqs(simulate_lines(cf) / 2,
                   rep(c("A", "B"), c(cf$n_pool_A, cf$n_pool_B)))
  a <- Pf["A", ]; b <- Pf["B", ]
  va <- sum(d^2 * (1 - 2 * b)^2 * a * (1 - a))
  vb <- sum(d^2 * (1 - 2 * a)^2 * b * (1 - b))
  vs <- 4 * sum(d^2 * a * (1 - a) * b * (1 - b))
  y2r <- (a - b)^2
  data.frame(fst = fst, var_GCA = va + vb, var_SCA = vs,
             frac_SCA = vs / (va + vb + vs), mean_H = heterosis_expected(a, b, d),
             rel_cov = mean((d - mean(d)) * (y2r - mean(y2r))) / (mean(d) * mean(y2r)))
}
rl <- do.call(rbind, lapply(grid_fst, reloc))
# The same sweep for pool seeds 1 to 20, same d: grid maximum of the GCA curve
# (a property of the draw; the expected peak is not) and the behaviour of the total.
rl_seeds <- lapply(1:20, function(sd_) do.call(rbind, lapply(grid_fst, reloc, seed = sd_)))
peak_by_seed <- vapply(rl_seeds, function(r) r$fst[which.max(r$var_GCA)], numeric(1))
total_var <- function(r) r$var_GCA + r$var_SCA
n_seeds <- function(f) sum(vapply(rl_seeds, f, logical(1)))
n_tot_mono <- n_seeds(function(r) all(diff(total_var(r)) < 0))
n_tot_end  <- n_seeds(function(r) total_var(r)[nrow(r)] < total_var(r)[1])
n_sca_mono <- n_seeds(function(r) all(diff(r$var_SCA) < 0))
H_change <- vapply(rl_seeds, function(r) 100 * (r$mean_H[nrow(r)] / r$mean_H[1] - 1),
                   numeric(1))
n_rl <- nrow(rl)
stopifnot(total_var(rl)[5] > total_var(rl)[4],        # the non-monotone step quoted
          rl$var_SCA[n_rl] / rl$var_SCA[1] <          # share falls: numerator falls
            total_var(rl)[n_rl] / total_var(rl)[1],   # proportionally more than
          total_var(rl)[n_rl] < total_var(rl)[1])     # the denominator, which falls
pk_tab  <- table(peak_by_seed)
peak_txt <- paste0(sprintf("%.2f", as.numeric(names(pk_tab))), " in ", pk_tab,
                   collapse = ", ")
stopifnot(F_peak_axis > min(grid_fst), F_peak_axis < max(grid_fst),
          F_peak_axis > min(peak_by_seed), F_peak_axis < max(peak_by_seed),
          identical(rl, do.call(rbind, lapply(grid_fst, reloc, seed = 5))))
fmt(rl, 3)

#' 
## -----------------------------------------------------------------------------
#| label: fig-heterosis-relocation
#| fig-cap: "A neutral divergence sweep (the grid of @tbl-het-sweep with `fst` = 0.15 added), read through the combining-ability decomposition rather than through the mean: closed-form variances of heterosis over the factorial (@eq-het-var-components), evaluated at the realised pool frequencies of each draw, in squared trait units (those of $d_k^2$), against the target Balding-Nichols `fst` ($F_{BN}$). GCA is the sum of both pools' GCA variances. One draw per point (seed 5 for the pools; $d_k$ gamma with shape 2 and rate 4, seed 4; 25 + 25 inbred lines, 2000 markers), no replication; values in @tbl-het-relocation."
#| fig-alt: "Line chart of the variance of heterosis over the factorial against target fst from 0.02 to 0.45. The SCA variance falls steeply across the whole range; the GCA variance of both pools rises much less, peaks inside the range and turns down."
plot(rl$fst, rl$var_GCA, type = "b", pch = 19, col = book_pal[["ink"]],
     ylim = range(0, rl$var_GCA, rl$var_SCA),
     xlab = expression("target " * F[BN] * " between pools"),
     ylab = expression("variance of heterosis (squared trait units of " * d[k] * ")"))
lines(rl$fst, rl$var_SCA, type = "b", pch = 15, col = book_pal[["mid"]])
legend("right", c("GCA (both pools)", "SCA"), bty = "n", cex = 0.8,
       pch = c(19, 15), col = book_pal[c("ink", "mid")])
grid()

#' 
#' Take the three variance columns in order, because the headline is in the arithmetic
#' between them.
#' 
#' SCA variance falls by
#' `r round(100 * (1 - rl$var_SCA[nrow(rl)] / rl$var_SCA[1]))` % across the sweep, a
#' drop of `r round(rl$var_SCA[1] - rl$var_SCA[nrow(rl)], 1)` units. GCA variance
#' ends `r round(100 * (rl$var_GCA[nrow(rl)] / rl$var_GCA[1] - 1))` % above where it
#' started, a gain of `r round(rl$var_GCA[nrow(rl)] - rl$var_GCA[1], 1)` units, and
#' has its largest value on this grid at an `fst` of
#' `r rl$fst[which.max(rl$var_GCA)]`. The position of the grid maximum is a property of
#' this draw, not of the model: repeating the sweep for pool seeds 1 to
#' `r length(peak_by_seed)` on the same grid and the same $d$, the grid maximum fell at
#' `r peak_txt`. The curve is flat near its top, so a grid of single draws locates the
#' peak only to the range of those values. What the model gives is the expected peak on
#' this axis, computed from @eq-het-gca-peak with the sample-frequency offset of
#' @tbl-het-gca-peak,
#' `r round(F_peak_axis, 2)`, which lies inside that range. So the GCA gain recovers about
#' `r round(100 * (rl$var_GCA[nrow(rl)] - rl$var_GCA[1]) / (rl$var_SCA[1] - rl$var_SCA[nrow(rl)]))` %
#' of what SCA lost. The rest is gone: total variance in heterosis over the
#' factorial falls from `r round(rl$var_GCA[1] + rl$var_SCA[1], 1)` to
#' `r round(rl$var_GCA[nrow(rl)] + rl$var_SCA[nrow(rl)], 1)`, a
#' `r round(100 * (1 - (rl$var_GCA[nrow(rl)] + rl$var_SCA[nrow(rl)]) / (rl$var_GCA[1] + rl$var_SCA[1])))` %
#' decline between the end rows. Expected heterosis is flat in $F_{BN}$
#' (@eq-het-bn-total), but that is a statement about the expectation: the realised
#' mean of $H$ for the $d$ of this section is not the same from row to row (`mean_H`
#' runs from `r fmt(min(rl$mean_H), 1)` to `r fmt(max(rl$mean_H), 1)`), and over pool
#' seeds 1 to `r length(rl_seeds)` its change between the end rows runs from
#' $`r sprintf("%+.1f", min(H_change))`$ to $`r sprintf("%+.1f", max(H_change))`$ %.
#' 
#' Read those four percentages as one realisation, not as constants. They come from
#' a single pair of seeds -- `seed = 5` for the pool frequencies, `set.seed(4)` for
#' $d$ -- with no dispersion reported for them, and they will move if either
#' changes. What does not depend on the seed concerns expectations only.
#' $\mathbb{E}[\sigma^2_{SCA,k}]$ is a multiple of $(1 - F_{BN})^2$ and falls; and
#' @eq-het-var-bn gives for the expected total of the three components at a locus
#' $2 d_k^2\,p^{*}q^{*}(1 - F_{BN})\,\big[1 - 2p^{*}q^{*}(1 - F_{BN})\big]$, which,
#' with $p^{*}q^{*}(1 - F_{BN}) \le 1/4$, does not rise with $F_{BN}$.
#' The expected GCA variance need not fall (@eq-het-gca-peak). A single draw need not
#' follow either expectation row by row: here the total goes from
#' `r round(rl$var_GCA[4] + rl$var_SCA[4], 1)` at `fst` = `r rl$fst[4]` to
#' `r round(rl$var_GCA[5] + rl$var_SCA[5], 1)` at `fst` = `r rl$fst[5]`. Over pool
#' seeds 1 to `r length(rl_seeds)`, on the same grid and $d$, the total falls at every
#' step in `r n_tot_mono`, ends below the first row in `r n_tot_end`, and the SCA
#' variance falls at every step in `r n_sca_mono`.
#' 
#' The share of that variance which is specific falls from
#' `r round(rl$frac_SCA[1], 3)` to `r round(rl$frac_SCA[nrow(rl)], 3)`. That
#' statement -- about the share -- is the one the sweep supports; "the dominance
#' expressed as SCA reappears as GCA" is not, and the two variance columns of
#' @tbl-het-relocation are why.
#' 
#' The share result itself is not new in direction. @reif2007 prove, for one
#' biallelic locus, that the ratio of dominance to additive variance in a hybrid
#' population falls as its two parent populations diverge -- comparing a divergent
#' pair with two samples of a synthetic of both, at the same mean frequency -- and
#' conclude that superior hybrids then become predictable from general combining
#' ability effects. With $a = 0$ their two variances are the per-locus terms of
#' @eq-het-var-components, so a share like `frac_SCA` is at one locus a monotone
#' increasing function of their ratio (the ratio divided by one plus the ratio): the
#' direction at one locus is theirs.
#' What differs in this section is that the variances are summed over loci and the
#' pools are Balding-Nichols draws, neither of which their theorem covers; with
#' $a \ne 0$ their additive variance also carries the additive effect, which
#' cancelled out of $H$ in the mid-parent derivation (@eq-het-value). The ratio in
#' @tbl-het-relocation (`frac_SCA`) is $\sigma^2_{SCA}$ over
#' $\sigma^2_{GCA_A} + \sigma^2_{GCA_B} + \sigma^2_{SCA}$. A share can fall because
#' its numerator falls, because its denominator rises, or both: here, between the
#' end rows, both the numerator and the denominator fall, the numerator
#' proportionally more.
#' 
#' ::: {.callout-warning}
#' ## Neutral divergence shrinks the part of hybrid variation that only a cross can reveal
#' 
#' *Neutral* divergence -- drift, the only kind on this sweep -- does not buy
#' expected heterosis, and it does not move heterosis from one combining-ability
#' component into the other. In expectation it **shrinks the part of hybrid
#' variation that only a cross can reveal**, destroying SCA variance faster than it
#' builds GCA variance. No additive model is fitted here and no accuracy is computed.
#' Divergence that is *aligned* with dominance is a different matter, taken up in
#' @sec-heterosis-alignment; on this sweep $d$ is drawn independently of the
#' frequencies, so alignment is zero in expectation over the draw, not exactly in
#' each realised row (`rel_cov` of @tbl-het-relocation runs from
#' $`r fmt(min(rl$rel_cov), 3)`$ to $`r fmt(max(rl$rel_cov), 3)`$).
#' :::
#' 
## -----------------------------------------------------------------------------
#| label: chk-het-sca-share
# expected SCA share (ratio of expected variances, d independent of p*) for
# ancestral p* ~ U(lo, hi)
sca_share <- function(Fbn, lo = anc[1], hi = anc[2]) {
  E <- function(g) integrate(g, lo, hi, rel.tol = 1e-10)$value
  num <- E(function(p) E_var(p, Fbn)$sca)
  num / (num + 2 * E(function(p) E_var(p, Fbn)$gca))
}
low_p <- c(0.05, 0.2)                    # a spectrum near one extreme
stopifnot(sca_share(min(grid_fst)) > 0.5, sca_share(max(grid_fst)) < 0.5,
          sca_share(min(grid_fst), low_p[1], low_p[2]) < 0.5)

#' 
#' This sharpens a question @sec-genomic-prediction will have to leave open. That
#' chapter fits one additive effect per marker and notes that such a model cannot represent
#' SCA at all. The sweep says how large the unrepresentable share is, and how it
#' moves: against poorly separated pools most of the variance in heterosis is
#' specific; against well separated ones a minority is. Both levels belong to the
#' ancestral frequencies drawn here (uniform on [`r anc[1]`, `r anc[2]`]): per locus
#' the expected share depends on $p^{*}q^{*}$, and with ancestral frequencies
#' concentrated near the extremes the specific part can be a minority even at low
#' divergence (expected share at `fst =` `r min(grid_fst)`:
#' `r fmt(sca_share(min(grid_fst)), 2)` for those frequencies,
#' `r fmt(sca_share(min(grid_fst), low_p[1], low_p[2]), 2)` for $p^{*}$ uniform on
#' [`r low_p[1]`, `r low_p[2]`]). These are shares of the
#' variance in *heterosis*, not of total hybrid value, whose parental-mean part is
#' additive at every $F_{BN}$. The nearest empirical statement this chapter can cite is
#' that of @technow2014, for Dent and Flint heterotic groups: they report that the
#' contribution of SCA variance to total genetic variance was comparatively small in
#' their data, and high prediction accuracy from models that include GCA effects (their
#' genomic best linear unbiased prediction (GBLUP) model fitted GCA and SCA terms and their BayesB model additive and dominance
#' effects, so that accuracy is not that of an additive model). The sentence that
#' follows from this chapter is that a small SCA share in well-separated groups is
#' consistent with the mechanism of this section. The quantities differ -- their share
#' is of total genetic variance, this chapter's is of the variance in heterosis -- and
#' a single observational study in one crop cannot test the mechanism.
#' 
#' :::: {.callout-warning}
#' ## A smaller SCA share is not a better programme, and this is not a licence to maximise $F_{ST}$
#' 
#' Three things stay true at every point on that sweep, all of them in expectation over
#' the draw of the pools (the sweep itself is one draw per point). Expected heterosis does not
#' change. The gene diversity spent to buy
#' the divergence is spent for good: $GD_T$ falls by what $GD_{BS}$ gains, and
#' $GD_{WS}$ by twice that (@sec-heterosis-flat). And $\sigma^2_{SCA} \to 0$ is the limit in which no cross is better than its
#' parents predict -- there is nothing left to *find* by testing combinations, which
#' is the activity the whole factorial exists to support. Past the peak of the GCA
#' curve in @fig-heterosis-relocation even the predictable part, the GCA variance,
#' shrinks: at
#' $F_{BN} = 1$ there is no
#' combining-ability variance of either kind, because no two lines in a pool differ.
#' 
#' The falling SCA share is therefore a fact about what a predictor can express, not
#' a gain. A programme reading it as one would be congratulating itself on having
#' less to predict.
#' 
#' So this is a second argument, independent of the diversity-side one of
#' @sec-heterosis-flat, against maximising the statistic $F_{ST}$ -- an argument
#' against a high value, which @sec-stages Trap 3 also gives. Neither argument supports a
#' lower edge: in @tbl-het-relocation the SCA variance and the total are largest in
#' the row of lowest divergence.
#' ::::
#' 
#' ### What this says about ranking crosses
#' 
#' The F1 of two fixed lines is genetically uniform, so the progeny-variance term
#' that drives the usefulness criterion of stage S2 (@tbl-hp-stages; the criterion is
#' set out in @sec-stages) is zero for the hybrid itself, and cross ranking reduces to ranking means. That is true, and it is why
#' this book ranks hybrids on an index rather than on $\mu + i h \sigma$.
#' 
#' It does not follow that the ranking is easy. The *mean* of an F1 contains an SCA
#' term that an additive $\mathbf{G}$ omits entirely, and @sec-heterosis-relocation
#' sized its share of the variance in heterosis: under the ancestral frequencies
#' drawn there, a majority of it against weakly separated pools and a minority
#' against well separated ones; and zero only where, at
#' every locus, at least one of the two pools is fixed -- one pool fixed everywhere
#' is a special case of that, not the condition. The
#' progeny variance collapses; the specific combining ability in the mean does not.
#' 
#' ## Running this on a real programme {#sec-heterosis-protocol}
#' 
#' Eight steps, in the order they have to be executed on a maize-type programme's
#' own data. Each one names the function to call, the quantity to check and what
#' failure looks like. Every number in these steps is computed on simulated
#' genotypes with known $d$, without genotype x environment interaction or missing
#' plots. Apart from the added error draws of @sec-heterosis-step7, which illustrate
#' the aliasing of SCA with plot error, no step is exercised on data with error, and
#' none with missing crosses in a fitted trial or with unknown $d$. The inbred check
#' of step 1, and steps 2 and 5, need only genotypes and pool labels. Pricing a
#' failure of that check (`heterosis_value()` on the parent matrix) also needs a
#' weight per locus, which is chosen in step 3: that part of step 1 comes after step
#' 3, the one exception to the order, and under the third option of step 3 (no $d$)
#' the failure is detected and not priced. The first option of step 3 needs hybrid
#' data, and step 4 needs the hybrid set whose line usage enters the comparison (the
#' one used here was selected on an index, which needs trait predictions). In every
#' **Call** line `GL` is the line genotype matrix coded 0/1, the package convention
#' for line-level functions; this chapter's `simulate_lines()` returns 0/2, which is
#' why its code passes `L / 2`. Data coded 0/1/2 must be halved once, before step 1,
#' and never again.
#' 
#' Steps 6-8 need more, and the requirement is worth naming because it is the
#' reason these steps are rarely run. $H_{ij}$ is a **mid-parent difference**, so
#' fitting the decomposition on real data needs the hybrid trial *and* per-se
#' phenotypes of the parent lines, measured on the same scale as the hybrid trial:
#' a separate inbred-level trial, in the same environments, with a common check set
#' or an overlapping design to put the two on one scale. Very few programmes run
#' one, because inbred per-se performance has no commercial value. Without it what
#' the two-way layout of step 6 fits is hybrid *performance*, not heterosis, and
#' its row effects estimate the GCA of @eq-hp-gca-sca against the testers in the
#' layout. On the complete factorial of the pool-A and pool-B lines that is the GCA
#' for heterosis of @sec-heterosis-gca-sca **plus** the parent's own additive
#' contribution $\sum_k a_k\,\delta u_{ik}$, the term that is not in $H$ at all; with
#' a subset of testers the dominance part is taken at the testers' frequencies
#' $\bar v_k$ (@eq-mating-gca). Both decompositions are legitimate; they are not the
#' same decomposition, and on the complete factorial the difference is exactly the
#' parental additive part.
#' 
#' ### Step 1 -- Verify the parents are inbred, and price it if they are not {#sec-heterosis-step1}
#' 
#' Every formula in this chapter rests on the premise that the parents are fully inbred (@sec-heterosis-premises). It is checkable in one
#' line: an inbred line's self-coancestry is exactly 1, and its heterozygous
#' fraction exactly 0 (@tbl-het-step1-check).
#' 
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step1-check
#| tbl-cap: "Check of the inbred premise on the simulated lines (25 + 25, coded 0/1): smallest self-coancestry, largest fraction of heterozygous loci in any line, and largest absolute dominance value, `heterosis_value()`, of any line (the trait units of the $d_k$)."

stopifnot(isTRUE(all.equal(diag(molecular_coancestry(L / 2)), rep(1, nrow(L)),
                           check.attributes = FALSE)),
          max(abs(heterosis_value(rbind(U, V), d))) == 0)
kv(c(min_self_coancestry = min(diag(molecular_coancestry(L / 2))),
     max_het_fraction    = max(rowMeans(L / 2 == 0.5)),
     dominance_value_of_the_most_heterozygous_line =
       max(abs(heterosis_value(rbind(U, V), d)))))

#' 
#' If those numbers are not 1, 0 and 0, the parents are not fixed and the mid-parent
#' already carries dominance of its own. On the simulated lines they are 1, 0 and 0 by
#' construction, since the matrix is coded 0/1; the check is meaningful on real data. To
#' size the resulting error in one configuration, build parents that are *intra-pool* F1s instead of inbred lines -- one
#' random cross within each pool, so each parent sits at its pool's random-mating
#' heterozygosity -- then cross them across pools by drawing one gamete per parent
#' per locus (@tbl-het-step1-noninbred):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step1-noninbred
#| tbl-cap: "Intra-pool F1 parents (one random cross within each pool per parent, 25 + 25 parents, seeds 101 and 102) crossed over the full A x B factorial with one gamete per parent per locus, five independent gamete draws (seeds 201 to 205), $d_k$ as drawn for the chapter (seed 4). `parent_het_fraction`: fraction of parental loci heterozygous; `closed_form`: `heterosis_expected()` at the parents' pool frequencies (@eq-het-expected); `simulated_hybrid`, `simulated_gain`: mean dominance value of the hybrids, and mean hybrid minus mid-parent, averaged over the five draws; `sd_across_draws`: s.d. over draws of the mean hybrid value, equal for the gain because the parental term is fixed; `exact_sum_d_y2`: $\\sum_k d_k y_k^2$ at the inbred lines' pool frequencies; `overstatement`: `closed_form` over `simulated_gain`. `unit` gives the unit of each row; `d` is the dominance-effect scale of the chapter."
intra_pool_f1 <- function(W, n, seed) {
  set.seed(seed)
  (W[sample.int(nrow(W), n, TRUE), ] + W[sample.int(nrow(W), n, TRUE), ]) / 2
}
ZA  <- intra_pool_f1(U, nrow(U), 101)
ZB  <- intra_pool_f1(V, nrow(V), 102)
pd2 <- expand.grid(a = seq_len(nrow(ZA)), b = seq_len(nrow(ZB)))

# One gamete per parent per locus, five independent draws of the whole factorial.
draw <- t(vapply(seq_len(5), function(r) {
  set.seed(200 + r)
  gA <- matrix(rbinom(length(ZA), 1, ZA), nrow(ZA))[pd2$a, ]
  gB <- matrix(rbinom(length(ZB), 1, ZB), nrow(ZB))[pd2$b, ]
  H  <- heterosis_value((gA + gB) / 2, d)
  mp <- (heterosis_value(ZA, d)[pd2$a] + heterosis_value(ZB, d)[pd2$b]) / 2
  c(hybrid_value = mean(H), mid_parent_gain = mean(H - mp))
}, numeric(2)))

closed_form <- heterosis_expected(colMeans(ZA), colMeans(ZB), d)
fmt(data.frame(quantity = c("parent_het_fraction", "closed_form", "simulated_hybrid",
                            "simulated_gain", "sd_across_draws", "exact_sum_d_y2",
                            "overstatement"),
               value = c(mean(c(ZA, ZB) == 0.5), closed_form,
                         mean(draw[, "hybrid_value"]), mean(draw[, "mid_parent_gain"]),
                         # parental term fixed across draws: same s.d. for the gain
                         sd(draw[, "hybrid_value"]), sum(d * (pA - pB)^2),
                         closed_form / mean(draw[, "mid_parent_gain"])),
               unit = c("fraction", rep("sum over loci, trait units of $d_k$", 5), "ratio")), 3)

#' 
#' Result. The parents carry
#' `r fmt(mean(c(ZA, ZB) == 0.5), 3)` of their loci heterozygous.
#' `heterosis_expected()` is still correct about the *hybrid*: it predicts
#' `r fmt(closed_form, 1)` against a simulated
#' `r fmt(mean(draw[, "hybrid_value"]), 1)` (s.d. `r fmt(sd(draw[, "hybrid_value"]), 2)`
#' over five gamete draws), because that formula uses gamete frequencies only and
#' does not care what the parents' own genotypes are. What it is not correct about
#' is the *gain*: the mid-parent difference is
#' `r fmt(mean(draw[, "mid_parent_gain"]), 1)`, the same
#' `r fmt(sd(draw[, "hybrid_value"]), 2)` standard deviation shifted down by the
#' parents' own dominance value, so reading the closed form as heterosis overstates
#' the gain by a factor of
#' `r fmt(closed_form / mean(draw[, "mid_parent_gain"]), 2)`. Beside the simulated
#' gain stands the $\sum_k d_k y_k^2$ of @sec-heterosis-identity at the frequencies
#' of the inbred lines, `r fmt(sum(d * (pA - pB)^2), 1)`.
#' 
#' Interpretation, with its limit. The correction is not a fudge factor: it is the
#' parents' own dominance contribution,
#' `r fmt(mean(draw[, "hybrid_value"]) - mean(draw[, "mid_parent_gain"]), 1)` here,
#' which `heterosis_value()` computes on the parent matrix directly and which is
#' exactly zero under the inbred premise. Subtracting it gives the mid-parent gain
#' of these parents. $\sum_k d_k y_k^2$ is the expectation of that gain over draws
#' of the parents and of the gametes: a parent that is the F1 of two lines drawn at
#' random from its pool has mean gamete frequency $p$ and is heterozygous with
#' probability $2pq$, so the expected gain at a locus is
#' $d_k\,(p_A + p_B - 2p_Ap_B - p_Aq_A - p_Bq_B) = d_k\,y^2$. The parents are drawn
#' **once** in @tbl-het-step1-noninbred. The parental term is the same in the five replicates, and the
#' standard deviation over gamete draws says nothing about the departure of this one
#' parent draw from the expectation. @tbl-het-step1-parent-draws replicates the parent
#' draw. Given the parents, the expectation over gametes is `heterosis_expected()` at
#' their frequencies minus their mean dominance value, so no gametes are simulated;
#' the chunk checks that against a loop over the parent pairs and checks the mean over
#' draws against $\sum_k d_k y_k^2$ within four Monte Carlo standard errors.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step1-parent-draws
#| tbl-cap: "Intra-pool F1 parents redrawn 1000 times (one seed per replicate and pool: 10001 to 11000 for pool A, 20001 to 21000 for pool B; unit of replication: one set of 25 + 25 parents) on the chapter's pools and $d$. `closed_form`: `heterosis_expected()` at the parents' frequencies; `gain`: expected mid-parent gain given those parents (expectation over gametes); `overstatement`: their ratio. Mean, s.d. and 10, 50 and 90 % quantiles over the parent draws; `closed_form` and `gain` are sums over loci in the trait units of the $d_k$, the ratio is dimensionless."
gain_given_parents <- function(ZA, ZB) {
  closed <- heterosis_expected(colMeans(ZA), colMeans(ZB), d)
  gain <- closed - (mean(heterosis_value(ZA, d)) + mean(heterosis_value(ZB, d))) / 2
  c(closed_form = closed, gain = gain, overstatement = closed / gain)
}
gA <- ZA[pd2$a, ]; gB <- ZB[pd2$b, ]          # literal oracle, parent pair by pair
stopifnot(isTRUE(all.equal(
  gain_given_parents(ZA, ZB)[["gain"]],
  mean(drop((gA + gB - 2 * gA * gB) %*% d) -
       (heterosis_value(ZA, d)[pd2$a] + heterosis_value(ZB, d)[pd2$b]) / 2))))
pr1 <- t(vapply(seq_len(1000), function(r)    # intra_pool_f1() seeds each draw
  gain_given_parents(intra_pool_f1(U, nrow(U), 10000 + r),
                     intra_pool_f1(V, nrow(V), 20000 + r)), numeric(3)))
sum_dy2 <- sum(d * (pA - pB)^2)
stopifnot(abs(mean(pr1[, "gain"]) - sum_dy2) < 4 * sd(pr1[, "gain"]) / sqrt(nrow(pr1)))
within_sd <- mean(abs(pr1[, "gain"] - sum_dy2) < sd(draw[, "hybrid_value"]))
fmt(t(apply(pr1, 2, function(x) c(mean = mean(x), sd = sd(x),
                                  quantile(x, c(0.1, 0.5, 0.9))))), 2)

#' 
#' The factor also depends on the configuration. With the pool frequencies given, the
#' ratio of the two expectations for parents like the F1 parents above is
#' $\mathbb{E}[H] / \big(\mathbb{E}[H] - \sum_k d_k H_{S,k}\big)$, with
#' $H_{S,k} = p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$ the within-pool heterozygosity of locus
#' $k$. For parents whose heterozygosity is a given fraction of that of those F1
#' parents, the subtracted sum is multiplied by that fraction; each generation of
#' selfing halves the fraction in expectation without moving the expected
#' frequencies, and fixed parents have fraction zero.
#' @tbl-het-step1-factor evaluates the ratio; it is algebra on one pool draw per
#' `fst`, at pool seed `r book_cfg$seed` (that of the chapter's pool pair, not the
#' seed of the sweep of @tbl-het-sweep), and not a simulation of the parents.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step1-factor
#| tbl-cap: "Ratio of expected hybrid dominance value $E[H]$ to expected mid-parent gain, which is $E[H]$ less the parental term: the fraction in the column name times $\\sum_k d_k H_{S,k}$, $H_{S,k} = p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$. Rows: target `fst`, one draw of the pools per row by `simulate_lines()` at seed 1, same $d$; the row `fst` = 0.15 is the chapter's pool pair, and the other rows are not the draws of @tbl-het-sweep (seed 5). Columns: parental heterozygosity as a fraction of that of an intra-pool F1 parent (1; 1/2 and 1/4, the expectation after one and two generations of selfing; 0, fixed parents). Dimensionless."
het_frac <- c(`parent het 1` = 1, `parent het 1/2` = 1/2, `parent het 1/4` = 1/4,
              `parent het 0` = 0)
fac <- do.call(rbind, lapply(c(0.02, book_cfg$fst, 0.45), function(f) {
  Pf <- pool_freqs(simulate_lines(modifyList(book_cfg, list(fst = f))) / 2, pool)
  H_f <- heterosis_expected(Pf["A", ], Pf["B", ], d)
  W_f <- sum(d * (Pf["A", ] * (1 - Pf["A", ]) + Pf["B", ] * (1 - Pf["B", ])))
  stopifnot(isTRUE(all.equal(H_f - W_f, sum(d * (Pf["A", ] - Pf["B", ])^2))))
  data.frame(fst = f, as.list(H_f / (H_f - het_frac * W_f)), check.names = FALSE)
}))
fmt(fac, 2)

#' 
#' Over the `r nrow(pr1)` parent draws the expected gain has mean
#' `r fmt(mean(pr1[, "gain"]), 1)` and s.d. `r fmt(sd(pr1[, "gain"]), 2)`, several
#' times the gamete s.d. of `r fmt(sd(draw[, "hybrid_value"]), 2)`; only
#' `r fmt(100 * within_sd, 0)` % of the draws put it within one gamete s.d. of
#' $\sum_k d_k y_k^2$. The factor of
#' `r fmt(closed_form / mean(draw[, "mid_parent_gain"]), 2)` of @tbl-het-step1-noninbred is one
#' parent draw: its central 80 % range over parent draws is
#' `r fmt(quantile(pr1[, "overstatement"], 0.1), 1)` to
#' `r fmt(quantile(pr1[, "overstatement"], 0.9), 1)`. It shrinks toward 1 as the
#' parents approach fixation and depends on the divergence between the pools, being
#' larger where $\sum_k d_k y_k^2$ is small relative to the heterozygosity of the
#' hybrid (@tbl-het-step1-factor).
#' 
#' **Call.** `diag(molecular_coancestry(GL))`; `heterosis_value()` on the parent
#' matrix, not only on the hybrids, with the weights per locus of
#' @sec-heterosis-step3.
#' **Check.** Self-coancestry 1 and heterozygous fraction 0 for every parent, up to
#' the genotyping error rate of the platform.
#' **Warning sign.** Any parent with a heterozygous fraction above that error
#' rate. Partially inbred parents (one or two generations of selfing, clonal maintenance of a heterozygous
#' plant) invalidate the mid-parent cancellation, not the hybrid prediction.
#' **Threshold.** A heterozygous fraction at or below the error rate; no value of
#' that rate is supplied here. `heterosis_value()` on the parent set is zero only
#' when no parent is called heterozygous; its value is what is at stake if the calls
#' are real. Above the threshold, subtract the parental term: the mid-parent gain is
#' the hybrid value minus the parents' mean, always.
#' 
#' ### Step 2 -- Compute pool frequencies, and keep them distinct from $p_0$ {#sec-heterosis-step2}
#' 
#' `pool_freqs(GL, pool)` returns one row per pool. These are the *current* cycle's
#' frequencies and they are supposed to move; they are not the frozen base $p_0$
#' against which the two inbreeding lenses (defined in @sec-hp-inbreeding, measured in
#' @sec-genomic-era) are measured; $p_0$ is defined in @sec-hp-popgen. Both objects
#' are frequency vectors over the same markers and confusing them produces a
#' heterosis prediction anchored to a population that no longer exists.
#' 
#' **Call.** `pool_freqs(GL, pool)` on the current cycle's line matrix.
#' **Check.** `nrow() == 2` and the pool labels are the heterotic groups, not
#' families or locations.
#' **Warning sign.** A pool frequency vector computed over *hybrids* rather than
#' lines. It is one vector, the column means of the hybrid set, so using it for both
#' pools sets $y \equiv 0$ and reports the divergence term as zero. Under uniform
#' line usage within pool (a complete factorial, or a balanced incomplete one) that
#' vector is $(p_A + p_B)/2$; otherwise it need not be: @sec-era-step1 checks the
#' identity on such uniform sets and shows it failing on a 60-hybrid truncation
#' selection, where usage is unequal.
#' **Threshold.** None; this is a bookkeeping step, and the only failure is silent.
#' 
#' ### Step 3 -- Decide what stands in for $d_k$, and say so {#sec-heterosis-step3}
#' 
#' Expected heterosis (steps 4 and 8), `heterosis_gca_sca()` (step 7), the variance
#' ratio of step 6 as computed here and the pricing of a failed check in step 1 need
#' a weight per locus; step 5 does not. Three defensible
#' choices, in decreasing order of what they require:
#' 
#' 1. **Estimated $d_k$** from a dominance model fitted on hybrid data. This is what
#'    the premise that the marker panel is the set of dominance loci (@sec-heterosis-premises) assumes exists, and it is the only option of the three that
#'    provides $\mathrm{cov}(d, y^2)$. This book neither fits such a model nor treats
#'    its data requirements, identifiability or the uncertainty of $\hat d_k$;
#'    every quantity computed from estimated effects, the sign of the covariance
#'    included, carries that uncertainty.
#' 2. **Flat $d_k \equiv 1$**, which makes $H$ proportional to marker distance and
#'    the whole calculation a function of the coancestry kernel
#'    (@sec-heterosis-distance). Everything in this chapter's frequency algebra
#'    still holds; what is lost is alignment, which is exactly the term flat $d$
#'    sets to zero.
#' 3. **No $d$ at all**, reporting only $GD_{BS}$ and `mean_sq_delta_p`, which is
#'    the frequency half of the divergence term and is exact
#'    (@sec-heterosis-alignment says what is missing).
#' 
#' The cost of choice 2 is measurable, and it is the correlation already computed
#' in @sec-heterosis-distance: under flat $d$ heterosis and marker distance are the
#' same statistic, and under the gamma-distributed $d$ used here the correlation
#' between them is `r round(cor(heterosis_value(ctx$X, d), 1 - fL[ab]), 2)`.
#' 
#' **Call.** `heterosis_value(X, d)` with whichever vector you have chosen, and
#' record the choice next to the number.
#' **Check.** `length(d) == ncol(X)` and $d$ indexed in the same marker order.
#' **Warning sign.** A report that gives expected heterosis without saying which of
#' the three choices produced it. At the correlation just quoted the choices are not
#' interchangeable for ranking crosses, and their absolute values are on different
#' scales altogether.
#' **Threshold.** If choice 2 is used, state that alignment is assumed zero, because
#' that is what flat $d$ asserts.
#' 
#' ### Step 4 -- Partition, and cross-check against the diversity partition {#sec-heterosis-step4}
#' 
#' `heterosis_partition(pA, pB, d)` returns `shared`, `divergence` and `total`.
#' With $d \equiv 1$ and divided by $m$ the first two are the $GD_T$ and $GD_{BS}$
#' of `gd_partition()`, and the chunk in @sec-heterosis-identity asserts that to a relative
#' tolerance of `1e-12`. Running both is a consistency test worth the two lines it costs --
#' but only if the two calls are given the **same line weights**, and by default
#' they are not.
#' 
#' The algebra says why. For any weights $\mathbf{w}_A$ over the lines of pool A
#' summing to 1 within the pool (`line_weights()` rescales usage this way), with
#' inbred lines, $\theta_A = \overline{p_{A,w}^2 + q_{A,w}^2}$ where
#' $p_{A,w} = \sum_i w_{A,i} u_{ik}$ is the *weighted* pool frequency, and the same
#' for $B$ and for $\theta_{AB}$. Substituting into `gd_partition()`'s definitions,
#' $GD_T = 1 - \bar f = \overline{2\bar p(1 - \bar p)}$ and
#' $GD_{BS} = \tilde f - \bar f = \overline{(p_{A,w} - p_{B,w})^2}/2$, which are
#' exactly `heterosis_partition()`'s two terms evaluated at $p_{A,w}$ and
#' $p_{B,w}$. So the identity holds for *any* weighting -- as long as both sides use
#' the same one. `gd_partition(idx, ctx)` weights each line by how often the
#' selection uses it (`line_weights()`), while `pool_freqs()` is unweighted. On the
#' full factorial usage is uniform and the two coincide; on a subset with unequal
#' usage they differ, shown here for one index-truncation selection (@tbl-het-step4-usage; its usage is in @tbl-het-step4-balance):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step4-usage
#| tbl-cap: "Shared and divergence terms per locus ($d_k \\equiv 1$) for one 60-hybrid index-truncation selection, from four sets of pool frequencies: all lines unweighted, the lines used unweighted, usage-weighted (`line_weights()`), and $GD_T$, $GD_{BS}$ of `gd_partition()` on the same selection. Error columns: per cent deviation from `gd_partition()`."
i_trunc <- sel_truncation(ctx, 60)     # index truncation: deliberately unbalanced
gp_sel  <- gd_partition(i_trunc, ctx)
GLh <- L / 2
wt  <- line_weights(i_trunc, ctx)
hp2 <- function(a, b) {
  heterosis_partition(a, b, rep(1, ctx$m))[c("shared", "divergence")] / ctx$m
}
cmp <- rbind(
  `all lines, unweighted`  = hp2(pA, pB),
  `lines used, unweighted` = hp2(colMeans(GLh[unique(ctx$ped$a[i_trunc]), ]),
                                 colMeans(GLh[unique(ctx$ped$b[i_trunc]), ])),
  `usage-weighted`         = hp2(as.vector(wt[["A"]] %*% GLh),
                                 as.vector(wt[["B"]] %*% GLh)),
  `gd_partition(idx, ctx)` = c(gp_sel[["GD_T"]], gp_sel[["GD_BS"]]))
stopifnot(isTRUE(all.equal(unname(cmp["usage-weighted", ]),
                           c(gp_sel[["GD_T"]], gp_sel[["GD_BS"]]))))
# theta_AB uses weights rescaled to 1 within each pool, not the global block
pAw <- as.vector(wt[["A"]] %*% GLh); pBw <- as.vector(wt[["B"]] %*% GLh)
th_AB <- theta_pools(i_trunc, ctx)[["theta_AB"]]
stopifnot(isTRUE(all.equal(th_AB, mean(pAw * pBw + (1 - pAw) * (1 - pBw)))),
          isTRUE(all.equal(th_AB / 4, drop((wt[["A"]] / 2) %*% ctx[["fL"]] %*% (wt[["B"]] / 2)))))
fmt(data.frame(cmp,
               shared_err_pct     = 100 * (cmp[, "shared"] / gp_sel[["GD_T"]] - 1),
               divergence_err_pct = 100 * (cmp[, "divergence"] / gp_sel[["GD_BS"]] - 1)), 3)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step4-balance
#| tbl-cap: "Line usage of the 60-hybrid index-truncation selection of @tbl-het-step4-usage: distinct pool-A and pool-B lines among its parents, the largest number of the selected crosses any one line enters, and the number of hybrids selected (counts)."

kv(c(lines_used_A = length(unique(ctx$ped$a[i_trunc])),
     lines_used_B = length(unique(ctx$ped$b[i_trunc])),
     max_line_use = max_line_use(i_trunc, ctx), n_sel = length(i_trunc)), 0)

#' 
#' Result. With usage weights on both sides the identity is exact to machine
#' precision -- the `stopifnot()` enforces it -- while the unweighted pool
#' frequencies of `pool_freqs()` overstate `shared` by
#' `r sprintf("%+.1f", 100 * (cmp["all lines, unweighted", "shared"] / gp_sel[["GD_T"]] - 1))` %
#' and understate `divergence` by
#' `r sprintf("%.1f", abs(100 * (cmp["all lines, unweighted", "divergence"] / gp_sel[["GD_BS"]] - 1)))` %
#' on this 60-hybrid truncation set, which uses only
#' `r length(unique(ctx$ped$a[i_trunc]))` pool-A lines with one of them in
#' `r max_line_use(i_trunc, ctx)` of the 60 crosses. Restricting the unweighted mean to
#' the lines actually used recovers part of the gap and not the rest, because the
#' usage *within* the used set is itself far from uniform.
#' 
#' How large the gap is depends on the selection. @tbl-het-step4-selections repeats
#' the "all lines, unweighted" comparison on truncation sets of three sizes, on a
#' greedy set on diversity alone, on greedy sets that add the index with a usage cap
#' (`max_use`) and on random sets. The four capped greedy sets are not a separate
#' kind of plan: at index weight 1, each holds the same 60 hybrids as index
#' truncation under the same cap (`sel_truncation_cap()`, asserted in the chunk), so
#' the diversity term of the greedy score changes none of the hybrids selected.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step4-selections
#| tbl-cap: "Per cent deviation of the unweighted all-line terms (`pool_freqs()`) from $GD_T$ and $GD_{BS}$ of `gd_partition()` under flat $d$, by hybrid selection, at the teaching scale (25 + 25 lines): index truncation of 30, 60 and 120 hybrids; 60-hybrid `sel_greedy()` sets with its index-weight argument `w` (not the line-usage weights) at 0, diversity alone (`greedy, index weight 0`), and at 1 with `max_use` 4, 6, 10, 15 (`greedy, index weight 1`), the latter four being the same hybrids as index truncation under the same cap (`sel_truncation_cap()`); and the minimum, median and maximum (each column separately) over 500 random 60-hybrid sets (seeds 1001 to 1500). `max_use`: largest number of selected crosses any line enters (NA for the random summaries)."
usage_gap <- function(i) {
  g <- gd_partition(i, ctx)
  e <- 100 * (unname(hp2(pA, pB)) / c(g[["GD_T"]], g[["GD_BS"]]) - 1)
  c(shared_err_pct = e[1], divergence_err_pct = e[2])
}
caps <- c(4, 6, 10, 15)
plans <- c(
  setNames(lapply(c(30, 60, 120), function(n) sel_truncation(ctx, n)),
           paste("truncation, n =", c(30, 60, 120))),
  list(`greedy, index weight 0` = sel_greedy(ctx, 60, w = 0)),
  setNames(lapply(caps, function(k) sel_greedy(ctx, 60, w = 1, max_use = k)),
           paste("greedy, index weight 1, max_use =", caps)))
for (k in caps)                  # capped greedy == capped truncation, as sets
  stopifnot(setequal(plans[[paste("greedy, index weight 1, max_use =", k)]],
                     sel_truncation_cap(ctx, 60, cap = k)))
gap_plan <- t(vapply(plans, function(i)
  c(usage_gap(i), max_use = max_line_use(i, ctx)), numeric(3)))
gap_rand <- t(vapply(seq_len(500), function(r) {
  set.seed(1000 + r)
  usage_gap(sample(ctx$N, 60))
}, numeric(2)))
gap_tab <- rbind(gap_plan,
  `random, min`    = c(apply(gap_rand, 2, min), NA),
  `random, median` = c(apply(gap_rand, 2, median), NA),
  `random, max`    = c(apply(gap_rand, 2, max), NA))
stopifnot(lengths(plans) == c(30, 60, 120, rep(60, 5)))     # caps did not stop short
fmt(gap_tab, 1)

#' 
#' Over the `r nrow(gap_rand)` random sets the divergence term is off by
#' $`r fmt(min(gap_rand[, 2]), 1)`$ to $`r fmt(max(gap_rand[, 2]), 1)`$ % (median
#' $`r fmt(median(gap_rand[, 2]), 1)`$ %); on the greedy set on diversity alone by
#' $`r fmt(gap_plan["greedy, index weight 0", 2], 1)`$ %; under the caps by
#' $`r fmt(min(gap_plan[grep("max_use", rownames(gap_plan)), 2]), 1)`$ to
#' $`r fmt(max(gap_plan[grep("max_use", rownames(gap_plan)), 2]), 1)`$ %; and on the
#' truncation sets by $`r fmt(min(gap_plan[1:3, 2]), 1)`$ to
#' $`r fmt(max(gap_plan[1:3, 2]), 1)`$ %. These are single sets of one simulated pool
#' pair, apart from the random ones.
#' 
#' Interpretation. The two functions are not inconsistent; they answer the same
#' question on two different populations -- a notional pool in which every line is
#' equally represented, and the pool as the selection actually weights it. Which one
#' a report wants depends on the question, and the only error is comparing one with
#' the other and calling the difference a bug.
#' 
#' **Call.** `heterosis_partition()` on the pool frequencies and
#' `gd_partition(idx, ctx)` on the hybrid set -- with the pool frequencies weighted
#' by `line_weights(idx, ctx)` if the two are to be compared at all.
#' **Check.** `shared / m == GD_T` and `divergence / m == GD_BS` under flat $d$,
#' **both computed from usage-weighted pool frequencies**. On the full factorial,
#' or under any uniform usage, the unweighted `pool_freqs()` satisfies this too.
#' **Warning sign.** A disagreement on a selected subset is almost always the
#' weighting above, not a coding error: check `line_weights()` first, and only then
#' whether the lines are coded 0/1 or the pool labels differ between the calls.
#' A $GD_{WI}$ that is not zero is the separate failure -- with inbred parents it
#' must be, and a non-zero value means the line matrix contains heterozygotes, back
#' to step 1.
#' **Threshold.** Machine precision when both sides carry the same weights. With
#' unweighted pool frequencies against a selected subset the gap depends on how
#' unequal the line usage is and spans the range of @tbl-het-step4-selections; no
#' single tolerance follows from it.
#' 
#' ### Step 5 -- Log `mean_sq_delta_p` every cycle {#sec-heterosis-step5}
#' 
#' `s1_monitor(GL, pool, cycle)` is the per-cycle panel. Of its three
#' complementarity columns only `mean_sq_delta_p` is exact -- it is $\overline{y^2}$, so
#' half of it is $GD_{BS}$ -- and `frac_opposite_fixed` is zero at the lower grid
#' points of the one-draw sweep in @sec-heterosis-flat.
#' 
#' **Call.** `s1_monitor()` once per cycle, appended to a single data frame.
#' **Check.** `mean_sq_delta_p / 2` against `gd_partition()`'s `GD_BS`, on the full
#' factorial, where line usage is uniform. On a selected subset the two agree when
#' the pool frequencies are usage-weighted (@sec-heterosis-step4); with the
#' unweighted frequencies `s1_monitor()` uses, agreement is not guaranteed, and the
#' difference depends on the plan's usage (@tbl-het-step4-selections).
#' **Warning sign.** `frac_opposite_fixed` used as the divergence statistic. In the
#' draw of the sweep of @sec-heterosis-flat it is exactly zero at every `fst` up to 0.10 -- not
#' one marker in `r book_cfg$m` -- while over the same span the divergence term has
#' already risen by a factor of
#' `r fmt(sw$divergence[sw$fst == 0.10] / sw$divergence[sw$fst == 0.02], 2)`
#' (`r fmt(sw$divergence[sw$fst == 0.02], 4)` to
#' `r fmt(sw$divergence[sw$fst == 0.10], 4)` per locus at $d = 1$). The first
#' non-zero grid point is at `fst` =
#' `r sw$fst[which(sw$frac_opposite_fixed > 0)[1]]`, by which point divergence has
#' risen `r fmt(sw$divergence[which(sw$frac_opposite_fixed > 0)[1]] / sw$divergence[1], 1)`-fold.
#' Over the `r length(per_seed)` pool seeds of @tbl-het-sweep-replicates the zero up to
#' 0.10 holds in `r n_opp0`.
#' **Threshold.** None; this step logs a descriptor. @sec-heterosis-flat (diversity
#' side) and @sec-heterosis-relocation (prediction side) argue against maximising
#' $F_{ST}$; the chapter gives no lower edge or bounds for a band.
#' 
#' ### Step 6 -- Check that the crossing layout identifies what you intend to fit {#sec-heterosis-step6}
#' 
#' This is the step most often skipped, and it is arithmetic, not opinion. The
#' general rule -- a crossing plan as a bipartite graph, the rank of the GCA design
#' matrix as lines minus connected components, and the accuracy of a testcross mean
#' against the number of testers with plot error included -- is developed in the
#' Mating and testing design part, later, at @sec-mating-connectivity and
#' @sec-mating-tester. This step keeps only what the heterosis decomposition adds:
#' the layout check on the chapter's own factorial, and the finite-population
#' correction for drawing testers from a pool of $n_B$. In this step $k$ is the number
#' of testers, as in @sec-mating-tester; everywhere else in the chapter it indexes
#' loci. The decomposition
#' $H_{ij} = \mu + g^A_i + g^B_j + s_{ij}$ is the two-way layout with identified rows
#' and columns. Count the degrees of freedom the layout actually provides (@tbl-het-step6-layout):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step6-layout
#| tbl-cap: "Degrees of freedom of the two-way layout when all 25 pool-A lines are crossed to the first 1, 2, 5 or 25 pool-B testers, one observation per cross. `rank_mu_gca`: rank of the design matrix with mean and GCA effects; `rank_with_sca`: rank with the GCA x GCA interaction added; `sca_df`: their difference; `residual_df`: crosses minus the saturated rank."
layout_df <- function(n_testers) {
  k <- which(ib <= n_testers)
  a <- factor(ia[k]); b <- factor(ib[k])
  X_add <- if (n_testers > 1) model.matrix(~ a + b) else model.matrix(~ a)
  X_sat <- if (n_testers > 1) model.matrix(~ a * b) else X_add
  data.frame(testers = n_testers, crosses = length(k),
             rank_mu_gca = qr(X_add)$rank, rank_with_sca = qr(X_sat)$rank,
             sca_df = qr(X_sat)$rank - qr(X_add)$rank,
             residual_df = length(k) - qr(X_sat)$rank)
}
ly <- do.call(rbind, lapply(c(1, 2, 5, book_cfg$n_pool_B), layout_df))
stopifnot(ly$rank_mu_gca[1] == ly$crosses[1],
          ly$sca_df == (nA - 1) * (ly$testers - 1), ly$residual_df == 0)
fmt(ly)

#' 
#' Result. With a single tester the $\mu + g^A$ model already has rank equal to the
#' number of crosses, so `sca_df` is 0: specific combining ability is not
#' estimable, not merely imprecise. From two testers onward `sca_df` is positive.
#' `residual_df` is 0 in every row, because there is one observation per cross.
#' With $H$ free of error, as here, SCA is *identifiable* from the layout at two
#' testers. On trial data with one observation per cross, $s_{ij}$, plot error and
#' interaction with environment are aliased in the residual: separating $s_{ij}$ from
#' plot error needs replicated crosses, and from its interaction with environment
#' more than one environment.
#' 
#' How much a small tester set costs for general combining ability is a separate
#' question with a closed-form answer. Averaging a pool-A line over $k$ testers
#' leaves it with $g^A_i$ plus the mean of $k$ specific deviations, so the
#' correlation between the testcross mean and the true $g^A$ is
#' 
#' $$\rho_k = \left[1 + \frac{\sigma^2_{SCA}}{\sigma^2_{GCA_A}}
#'         \cdot \frac{n_B - k}{k\,(n_B - 1)}\right]^{-1/2}$$ {#eq-het-rho-k}
#' 
#' where the second factor is the finite-population correction for drawing $k$ of
#' the $n_B$ available testers without replacement; at $k = n_B$ it vanishes and
#' $\rho_k = 1$ exactly, because the row mean of the complete factorial *is*
#' $\mu + g^A_i$. This is the least-squares accuracy $\rho$ of @sec-mating-tester
#' with $\sigma^2_g = \sigma^2_{GCA_A}$, $\sigma^2_s = \sigma^2_{SCA}$, $c = k$ and
#' no plot error ($\sigma^2_e = 0$, since $H$ here is known exactly); as
#' $n_B \to \infty$ the correction tends to $1/k$ and the two expressions coincide.
#' For $k$ from 1 to 5 every tester set is enumerated; for $k = 10$ the sets are
#' drawn at random (@tbl-het-step6-testers):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step6-testers
#| tbl-cap: "Correlation between a pool-A line's mean heterosis over $k$ pool-B testers and its $g^A_i$. `sets`: tester sets evaluated, all $\\binom{25}{k}$ of them (`method` all) or 4000 random draws (random; set $i$ seeded 55 + 100000 $k$ + $i$); `cor_mean`, `cor_sd`: mean and s.d. over those sets; `share_above`: share of them with a correlation above 0.85; `predicted`: the closed form $\\rho_k$ of @eq-het-rho-k; `resid`: `cor_mean` minus `predicted`; `mc_se`: Monte Carlo standard error of `cor_mean` (random rows only). One realisation of the pools and of $d$, no plot error."
Htab  <- matrix(H, nA, book_cfg$n_pool_B)   # rows = pool A, columns = pool B
stopifnot(isTRUE(all.equal(Htab, cs$mu + outer(cs$gca_A, cs$gca_B, "+") + cs$sca)))
v_gca <- pvar(cs$gca_A)                     # divisor n, as rho_k assumes
v_sca <- pvar(as.vector(cs$sca))
nBt   <- book_cfg$n_pool_B
rho_min <- 0.85                             # accuracy quoted in the threshold
rho_k <- function(k, v_e = 0, r = 1)        # @eq-het-rho-k, plus v_e / (k r)
  1 / sqrt(1 + (v_sca * (nBt - k) / (k * (nBt - 1)) + v_e / (k * r)) / v_gca)
n_sets <- 4000
tester_scan <- function(k) {
  all_sets <- k <= 5 || k == nBt
  S <- if (all_sets) combn(nBt, k) else
    vapply(seq_len(n_sets), function(i) {
      set.seed(55 + 100000 * k + i)             # 1000 * k would collide across k
      sample.int(nBt, k)
    }, integer(k))
  W <- matrix(0, nBt, ncol(S))                  # one column of weights 1/k per set
  W[cbind(as.vector(S), rep(seq_len(ncol(S)), each = k))] <- 1 / k
  r <- drop(cor(cs$gca_A, Htab %*% W))
  i <- ncol(S)                                  # literal check of one set
  stopifnot(isTRUE(all.equal(
    r[i], cor(rowMeans(Htab[, S[, i], drop = FALSE]), cs$gca_A))))
  data.frame(testers = k, sets = ncol(S), method = if (all_sets) "all" else "random",
             cor_mean = mean(r), cor_sd = if (ncol(S) > 1) sd(r) else 0,
             share_above = mean(r > rho_min), predicted = rho_k(k),
             resid = mean(r) - rho_k(k),
             mc_se = if (all_sets) NA else sd(r) / sqrt(ncol(S)))
}
ts <- do.call(rbind, lapply(c(1:5, 10, nBt), tester_scan))
at <- function(k, col = "cor_mean") ts[[col]][ts$testers == k]
stopifnot(isTRUE(all.equal(at(nBt), 1)),
          # not exact, with these signs, on THIS draw of the pools and of d
          at(1, "resid") < 0, ts$resid[ts$testers %in% 2:5] > 0)
knitr::kable(transform(fmt(ts, 4), mc_se = sprintf("%.4f", ts$mc_se)),  # fixed decimals
             align = "rrlrrrrrr")                       # mc_se stays right-aligned

#' 
#' Result. A single tester ranks pool-A lines for general combining ability with a
#' correlation of `r fmt(at(1), 2)` on average (s.d. `r fmt(at(1, "cor_sd"), 2)` over
#' the `r at(1, "sets")` possible testers); five testers give `r fmt(at(5), 2)` and
#' ten give `r fmt(at(10), 2)`. The mean over tester sets and the closed form differ
#' by at most `r fmt(max(abs(ts$resid)), 3)` at any $k$ in the table. With every set
#' enumerated the closed form is not exact at any $k$ from 1 to 5: on this
#' realisation the mean lies below it at $k = 1$ ($`r fmt(at(1, "resid"), 4)`$) and above it at $k = 2$ to 5 (by
#' `r fmt(min(ts$resid[ts$testers %in% 2:5]), 4)` to
#' `r fmt(max(ts$resid[ts$testers %in% 2:5]), 4)`). At $k = 10$ the residual,
#' $`r fmt(at(10, "resid"), 4)`$, carries a Monte Carlo standard error of
#' `r sprintf("%.4f", at(10, "mc_se"))`.
#' 
#' Reading of the residuals, and its limit. The deviations are small against the quantity
#' being predicted and the closed form is adequate to size a tester set in this
#' error-free case; it is an approximation to the mean correlation, and the cause of
#' the differences is not investigated. The scan
#' is a measurement on one realisation of the pools and of $d$, with the dispersion
#' over tester sets reported, not a validation of the formula at other pools.
#' 
#' Interpretation. The whole scan is driven by one ratio,
#' $\sigma^2_{SCA}/\sigma^2_{GCA_A} =$ `r fmt(v_sca / v_gca, 2)` here. That ratio
#' is what @sec-heterosis-relocation shows falling as the pools diverge, so the
#' number of testers a programme needs is not a constant of the crop: well
#' separated pools need fewer. Two limits. This is heterosis only -- the parental
#' additive contribution to testcross performance is not in $H$ and is not tested
#' here -- and it is one realisation of $d$ and one pool pair, so the ratio, and
#' with it every entry in @tbl-het-step6-testers, moves with the seed.
#' 
#' **Call.** `qr(model.matrix(...))$rank` on the layout you actually have, before
#' fitting anything; `heterosis_gca_sca()` only once the layout supports it.
#' **Check.** `sca_df > 0` if SCA is to be estimated; `residual_df > 0` if it is to
#' be tested.
#' **Warning sign.** A testcross file against one inbred tester per pool, analysed
#' as though it estimated SCA. For tester $t$ the value of $H_{it}$ is
#' $\mu + g^A_i + g^B_t + s_{it}$: $s_{it}$ differs among candidates and cannot be
#' separated from $g^A_i$ with one tester (@tbl-het-step7-noise sizes it for one
#' tester). A testcross performance record adds the candidate's additive
#' contribution, the tester's, and error.
#' **Threshold.** Two testers to identify SCA. For ranking GCA, at this
#' $\sigma^2_{SCA}/\sigma^2_{GCA_A}$ ratio of `r fmt(v_sca / v_gca, 2)` -- one
#' pool's GCA variance in the denominator, not the two-pool sum of
#' @sec-heterosis-relocation -- @eq-het-rho-k first exceeds
#' $\rho_k =$ `r rho_min` at $k =$ `r min(which(rho_k(seq_len(nBt)) > rho_min))`
#' testers. The enumerated mean is `r fmt(at(4), 4)` at four testers and
#' `r fmt(at(5), 4)` at five, while the s.d. over tester sets at five testers is
#' `r fmt(at(5, "cor_sd"), 3)` and only `r fmt(100 * at(5, "share_above"), 0)` % of
#' the five-tester sets are above `r rho_min`: a single set of five can fall on either
#' side. Ten testers give `r fmt(at(10), 2)`. These are error-free figures
#' ($\sigma^2_e = 0$). With plot error, the term $\sigma^2_e/(k\,r)$ of
#' @sec-mating-tester ($r$ plots per cross), divided by $\sigma^2_{GCA_A}$, enters
#' the bracket of @eq-het-rho-k: the accuracy at a given $k$ falls and the number of
#' testers required rises. At an error variance equal to $\sigma^2_{SCA}$ and one
#' plot per cross, an illustrative value, the formula gives
#' `r fmt(rho_k(5, v_sca), 2)` at five testers and first exceeds `r rho_min` at
#' $k =$ `r min(which(rho_k(seq_len(nBt), v_sca) > rho_min))`. Interaction with
#' environment is in neither expression.
#' Recompute the requirement when the ratio changes.
#' 
#' ### Step 7 -- Fit the decomposition and check it reconstructs {#sec-heterosis-step7}
#' 
#' `heterosis_gca_sca(U, V, d)` is @eq-het-gca-sca-terms, not a model fit: it needs no
#' solver and returns $\mu$, `gca_A`, `gca_B` and the `sca` matrix. On simulated $d$
#' it must reconstruct every hybrid exactly, and the chunks in
#' @sec-heterosis-gca-sca assert that, together with the `lm()` interaction
#' equivalence, to `1e-9` times the largest $|H_{ij}|$ (the render stops if either fails).
#' On real data $d$ is unknown, so the route reverses: fit
#' `lm(H ~ factor(a) + factor(b))` and take as $g^A$ and $g^B$ the row and column
#' effects **centred** to mean zero. The raw coefficients under R's default treatment
#' contrasts are differences from the first level and are not centred; on a complete
#' balanced factorial the centred effects are the row and column means of the table
#' minus its grand mean (equivalently, fit both factors with sum-to-zero contrasts,
#' `contr.sum`, and recover the effect of the last level as minus the sum of the
#' others). The residual then stands for $s_{ij}$ only if $H$ is free of error. On
#' trial data with one observation per cross it holds $s_{ij}$ together with plot
#' error and interaction with environment. The two routes coincide only on a
#' complete, balanced factorial with error-free $H$. @tbl-het-step7-noise checks the
#' centred effects on the chapter's own table and then adds plot error to it: a
#' normal error of variance $\sigma^2_e = \sigma^2_{SCA}$, an illustrative value, one
#' observation per cross, no interaction and no missing cross. With one observation per
#' cross the residual is the double-centred sum of $s_{ij}$ and error, so its
#' expected variance (divisor $n_A n_B$) over $\sigma^2_{SCA}$ is
#' $1 + (n_A - 1)(n_B - 1)/(n_A n_B)$.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step7-noise
#| tbl-cap: "The `lm()` route on the chapter's heterosis table (25 x 25 crosses): mean of the uncentred pool-A coefficients under R's default contrasts; one added error draw of variance $\\sigma^2_{SCA}$ (seed 11), with the residual variance over $\\sigma^2_{SCA}$ and the correlation of the residuals with $s_{ij}$; the same ratio as a mean over 200 error draws (seeds 1 to 200; unit of replication: one error table) beside its expectation; and, for the first pool-B line used as the only tester, the largest $|s_{i1}|$ over candidates and the correlation of $H_{i1}$ with $g^A_i$. Trait units of the $d_k$ for the first and last-but-one rows, dimensionless otherwise."
a_f <- factor(ia); b_f <- factor(ib)
raw_A <- c(0, coef(lm(H ~ a_f + b_f))[seq_len(nA - 1) + 1])  # treatment contrasts
cA <- coef(lm(H ~ a_f + b_f, contrasts = list(a_f = "contr.sum", b_f = "contr.sum")))
sum_A <- cA[seq_len(nA - 1) + 1]; sum_A <- c(sum_A, -sum(sum_A))
stopifnot(
  isTRUE(all.equal(unname(raw_A - mean(raw_A)), unname(cs$gca_A))),
  isTRUE(all.equal(unname(sum_A), unname(cs$gca_A))),
  isTRUE(all.equal(unname(rowMeans(Htab) - mean(Htab)), unname(cs$gca_A))),
  abs(mean(raw_A)) > tol_H)                         # uncentred mean is not zero
noisy_fit <- function(seed) {                       # residual of the additive fit
  set.seed(seed)
  Y <- Htab + matrix(rnorm(length(Htab), 0, sqrt(v_sca)), nA)
  res <- Y - outer(rowMeans(Y), colMeans(Y), "+") + mean(Y)
  stopifnot(isTRUE(all.equal(as.vector(res),       # literal oracle: lm()
                             unname(resid(lm(as.vector(Y) ~ a_f + b_f))))))
  c(ratio = pvar(as.vector(res)) / v_sca, cor = cor(as.vector(res), as.vector(cs$sca)))
}
stopifnot(isTRUE(all.equal(ia, as.vector(row(Htab)))),
          isTRUE(all.equal(ib, as.vector(col(Htab)))))
one <- noisy_fit(11)
many <- vapply(1:200, function(s) noisy_fit(s)[["ratio"]], numeric(1))
ratio_exp <- 1 + (nA - 1) * (nBt - 1) / (nA * nBt)
stopifnot(abs(mean(many) - ratio_exp) < 4 * sd(many) / sqrt(length(many)))  # 4 s.e.
kv(c(mean_raw_coef_A = mean(raw_A),
     resid_var_over_sca = one[["ratio"]], cor_resid_sca = one[["cor"]],
     mean_ratio_200_draws = mean(many), expected_ratio = ratio_exp,
     max_abs_s_tester1 = max(abs(cs$sca[, 1])),
     cor_H_tester1_gca = cor(Htab[, 1], cs$gca_A)), 3)

#' 
#' In that one draw the residual variance is `r fmt(one[["ratio"]], 2)` times the SCA
#' variance and the correlation of the residuals with $s_{ij}$ is
#' `r fmt(one[["cor"]], 2)`; over 200 draws the ratio averages `r fmt(mean(many), 2)`
#' against an expected `r fmt(ratio_exp, 2)`. With the first pool-B line as the only
#' tester, $s_{i1}$ reaches `r fmt(max(abs(cs$sca[, 1])), 1)` trait units, and the
#' correlation of the error-free $H_{i1}$ with $g^A_i$ is
#' `r fmt(cor(Htab[, 1], cs$gca_A), 2)`.
#' 
#' **Call.** `heterosis_gca_sca()` when $d$ is known (simulation); `lm()` with both
#' parent factors when it is not.
#' **Check.** With `heterosis_gca_sca()`: the reconstruction residual, and that all
#' three components are mean zero. On the `lm()` route reconstruction is an identity
#' (fitted value plus residual returns the data), so it checks nothing.
#' **Warning sign.** A non-zero mean for `gca_A` or `sca` as returned by
#' `heterosis_gca_sca()`, or for `lm()` effects after centring. The deviations are
#' taken from each pool's own line frequencies, so they sum to zero over that pool
#' by construction; a non-zero mean there means the frequencies used were not the
#' pool's. Uncentred `lm()` coefficients have non-zero means on a correct fit.
#' **Threshold.** Machine precision for the reconstruction by
#' `heterosis_gca_sca()`. **For the variance
#' components there is no threshold that transfers to a real pool**, and the
#' $\sqrt{2/n}$ figure quoted in @sec-heterosis-gca-sca is not one. It is one relative
#' standard deviation of the variance of $n$ **independent** observations, so even
#' for independent lines about a third of the GCA components falls outside it by
#' construction (`band_ind` in @tbl-het-step7-location), and it is valid only because the closed
#' forms are derived under the simulation's sampling model -- each line's genotype an
#' independent Bernoulli($p_k$) draw at every locus, hence unrelated lines and linkage
#' equilibrium within pool. A recycled heterotic pool satisfies neither: assumption
#' A3 (@sec-hp-cycle; declared in @sec-era-programme) makes within-pool recycling the
#' normal state of this system, so its lines share ancestors.
#' 
#' What a construction can measure is how the dispersion of the deviation of the
#' observed variance from its closed form changes when the lines are related, for the
#' part that founder sampling causes. Re-derive each pool as
#' `r book_cfg$n_pool_A` doubled haploids drawn from crosses among six of its own
#' members -- one Bernoulli draw per locus, so loci recombine freely and there is
#' **no physical linkage**, but the lines are related, and descent from six founders
#' induces linkage disequilibrium among them all the same. @tbl-het-step7-recycled
#' shows five such pairs of pools beside the independent lines, as an illustration of
#' what the deviations look like. The comparison that carries the inference follows
#' it (@tbl-het-step7-spread, @tbl-het-step7-location).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step7-recycled
#| tbl-cap: "Per cent deviation of the observed variance (divisor $n$) of each combining-ability component from its closed form (@eq-het-var-components). Rows draw1 to draw5: pairs of pools re-derived as 25 doubled haploids per pool from crosses among six founders of that pool (seeds 501 to 505); last row: the original, independently drawn lines. An illustration of single draws; the dispersion is in @tbl-het-step7-spread and @tbl-het-step7-location."
rel_dev <- function(A, B) {                     # % deviation, observed vs closed form
  p1 <- colMeans(A); p2 <- colMeans(B)
  cc <- heterosis_gca_sca(A, B, d)
  obs <- c(pvar(cc$gca_A), pvar(cc$gca_B), pvar(as.vector(cc$sca)))
  cf  <- c(sum(d^2 * (1 - 2 * p2)^2 * p1 * (1 - p1)),
           sum(d^2 * (1 - 2 * p1)^2 * p2 * (1 - p2)),
           4 * sum(d^2 * p1 * (1 - p1) * p2 * (1 - p2)))
  100 * (obs / cf - 1)
}
recycle <- function(W, n_found) {               # DH lines from crosses among founders
  fo <- W[sample.int(nrow(W), n_found), , drop = FALSE]
  t(vapply(seq_len(nrow(W)), function(i) {
    pr <- sample.int(n_found, 2)
    rbinom(ncol(W), 1, (fo[pr[1], ] + fo[pr[2], ]) / 2)
  }, numeric(ncol(W))))
}
dev <- t(vapply(seq_len(5), function(r) {
  set.seed(500 + r)                             # seeded per draw, not once
  rel_dev(recycle(U, 6), recycle(V, 6))
}, numeric(3)))
dimnames(dev) <- list(paste0("draw", seq_len(5)), c("GCA_A", "GCA_B", "SCA"))
tab7 <- rbind(dev, `independent lines` = rel_dev(U, V))
colnames(tab7) <- paste(colnames(tab7), "(%)")
fmt(tab7, 1)

#' 
#' Result 1. In the five draws the deviations range up to
#' `r sprintf("%.0f", max(abs(dev)))` % in absolute value; on the independently drawn
#' lines of the last row the three closed forms are within
#' `r sprintf("%.1f", max(abs(rel_dev(U, V))))` % of the observed variances. One draw
#' of each kind cannot show whether the recycled deviations are larger than those of
#' independent lines; @tbl-het-step7-spread and @tbl-het-step7-location measure that.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step7-spread
#| tbl-cap: "Spread of the per cent deviation of @tbl-het-step7-recycled over replicated draws. `sd_rec`, `sd_ind`: standard deviation over replicates of the deviation, for pools re-derived from six founders and for independent Bernoulli lines at the same pool frequencies; `ratio`: `sd_rec / sd_ind`, with a bootstrap 95 % interval (`ratio_lo`, `ratio_hi`; 2000 resamples of replicates); `p_F`: p-value of an F test of equal variances (it assumes normal deviations, which is not checked), printed as `< 2e-16` when it is below the double-precision epsilon (the upper-tail probability is representable, but `var.test` forms the two-sided value as 2 min(P, 1 - P) with the lower tail P rounded to 1, and so returns exactly 0). Location and tails of the same replicates are in @tbl-het-step7-location."
n_rep7 <- 1000
indep_lines <- function(n, p) matrix(rbinom(n * length(p), 1, rep(p, each = n)), n)
dev_rec <- t(vapply(seq_len(n_rep7), function(r) {
  set.seed(7000 + r)                            # seeded per replicate
  rel_dev(recycle(U, 6), recycle(V, 6))
}, numeric(3)))
dev_ind <- t(vapply(seq_len(n_rep7), function(r) {
  set.seed(8000 + r)
  rel_dev(indep_lines(nrow(U), pA), indep_lines(nrow(V), pB))
}, numeric(3)))
colnames(dev_rec) <- colnames(dev_ind) <- c("GCA_A", "GCA_B", "SCA")
band7 <- 100 * sqrt(2 / book_cfg$n_pool_A)
set.seed(1)                                     # bootstrap of the ratio of s.d.
boot_ratio <- replicate(2000, {
  i <- sample(n_rep7, replace = TRUE); j <- sample(n_rep7, replace = TRUE)
  apply(dev_rec[i, ], 2, sd) / apply(dev_ind[j, ], 2, sd)
})
q95 <- apply(dev_ind, 2, quantile, c(0.025, 0.975))
disp7 <- data.frame(
  sd_rec   = apply(dev_rec, 2, sd),  sd_ind = apply(dev_ind, 2, sd),
  ratio    = apply(dev_rec, 2, sd) / apply(dev_ind, 2, sd),
  ratio_lo = apply(boot_ratio, 1, quantile, 0.025),
  ratio_hi = apply(boot_ratio, 1, quantile, 0.975),
  p_F      = vapply(1:3, function(j) var.test(dev_rec[, j], dev_ind[, j])$p.value, 0),
  mean_rec = colMeans(dev_rec), mean_ind = colMeans(dev_ind),
  band_rec = colMeans(abs(dev_rec) > band7), band_ind = colMeans(abs(dev_ind) > band7),
  lo95_ind = q95[1, ], hi95_ind = q95[2, ],
  out95_rec = vapply(1:3, function(j)
    mean(dev_rec[, j] < q95[1, j] | dev_rec[, j] > q95[2, j]), 0))
tab_disp7 <- fmt(disp7, 3)
# fmt() would round a tiny p to 0; a p below machine epsilon prints as the floor, not as 0
tab_disp7$p_F <- format.pval(disp7$p_F, digits = 2, eps = .Machine$double.eps)
tab_disp7[, c("sd_rec", "sd_ind", "ratio", "ratio_lo", "ratio_hi", "p_F")]

#' 
## -----------------------------------------------------------------------------
#| label: tbl-het-step7-location
#| tbl-cap: "Location and tails of the per cent deviation of @tbl-het-step7-recycled over the same replicates as @tbl-het-step7-spread. `mean_rec`, `mean_ind`: mean deviation, recycled and independent; `band_rec`, `band_ind`: share of replicates outside $\\pm 100\\sqrt{2/n}$ per cent; `lo95_ind`, `hi95_ind`: central 95 % range of the independent deviations, in per cent; `out95_rec`: share of recycled replicates outside that range."
tab_disp7[, c("mean_rec", "mean_ind", "band_rec", "band_ind", "lo95_ind", "hi95_ind",
              "out95_rec")]

#' 
#' Result 2. The comparison is `r n_rep7` recycled pairs of pools (seeds 7001 to
#' `r 7000 + n_rep7`) against `r n_rep7` independent sets of `r book_cfg$n_pool_A` lines per pool drawn as
#' Bernoulli at the pool frequencies of the original lines (seeds 8001 to
#' `r 8000 + n_rep7`). Over those replicates the standard deviation of the deviation is
#' larger for recycled pools than for independent lines in all three components: by a
#' factor of `r fmt(disp7["GCA_A", "ratio"], 2)` (95 % interval
#' `r fmt(disp7["GCA_A", "ratio_lo"], 2)` to `r fmt(disp7["GCA_A", "ratio_hi"], 2)`)
#' for `GCA_A`, `r fmt(disp7["GCA_B", "ratio"], 2)`
#' (`r fmt(disp7["GCA_B", "ratio_lo"], 2)` to `r fmt(disp7["GCA_B", "ratio_hi"], 2)`) for
#' `GCA_B` and `r fmt(disp7["SCA", "ratio"], 2)`
#' (`r fmt(disp7["SCA", "ratio_lo"], 2)` to `r fmt(disp7["SCA", "ratio_hi"], 2)`) for
#' `SCA`. Independent lines already fall outside the $\sqrt{2/n}$ band in
#' `r fmt(100 * disp7["GCA_A", "band_ind"], 0)` % and
#' `r fmt(100 * disp7["GCA_B", "band_ind"], 0)` % of replicates for the two GCA
#' components, against `r fmt(100 * disp7["GCA_A", "band_rec"], 0)` % and
#' `r fmt(100 * disp7["GCA_B", "band_rec"], 0)` % for recycled pools. Measured against
#' the central 95 % range of the independent deviations, recycled pairs fall outside
#' in `r fmt(100 * disp7["GCA_A", "out95_rec"], 0)` %,
#' `r fmt(100 * disp7["GCA_B", "out95_rec"], 0)` % and
#' `r fmt(100 * disp7["SCA", "out95_rec"], 0)` % of replicates (`GCA_A`, `GCA_B`,
#' `SCA`), against the 5 % that independent lines give by construction. The mean
#' deviation of the recycled GCA components is below that of the independent ones
#' ($`r sprintf("%.1f", disp7["GCA_A", "mean_rec"])`$ and $`r sprintf("%.1f", disp7["GCA_B", "mean_rec"])`$ %
#' against $`r sprintf("%.1f", disp7["GCA_A", "mean_ind"])`$ and
#' $`r sprintf("%.1f", disp7["GCA_B", "mean_ind"])`$ %; the standard error of each mean is about
#' `r fmt(max(disp7[c("GCA_A", "GCA_B"), "sd_rec"]) / sqrt(n_rep7), 1)` points).
#' 
#' Interpretation, and its limits. A tolerance calibrated on independent lines is too
#' narrow for related lines in this construction, most of all for the specific
#' component, whose dispersion is the one that grows most in relative terms
#' (`r fmt(disp7["SCA", "ratio"], 2)`-fold, against
#' `r fmt(disp7["GCA_A", "ratio"], 2)` and `r fmt(disp7["GCA_B", "ratio"], 2)`). Counting the components of the five-draw table that lie outside the
#' $\sqrt{2/n}$ band (`r sum(abs(dev) > 100 * sqrt(2 / book_cfg$n_pool_A))` of
#' `r length(dev)`, `r sum(abs(dev[, c("GCA_A", "GCA_B")]) > 100 * sqrt(2 / book_cfg$n_pool_A))`
#' of them in the GCA columns) would suggest that the GCA components carry the failure
#' and the SCA component does not. The count is not a measure, because the band is one
#' standard deviation and the independent comparison is a single draw; the replicated
#' comparison shows a larger dispersion in all three components. Why the dispersion grows is not tested. The closed forms, being sums of
#' per-locus terms, contain neither the covariance between loci across lines
#' (linkage disequilibrium, here induced by descent from few founders) nor the
#' relatedness between lines; the construction changes both at once and does not
#' separate them. A third candidate is the loss of segregating loci under six founders,
#' which changes the effective number of loci that the statistic averages. Each is a
#' candidate explanation, not a result. The inference
#' is limited to this construction: six founders, one doubled haploid per F1, free
#' recombination, `r book_cfg$n_pool_A` lines per pool, one $d$ and one pool pair, and a comparison
#' against independent Bernoulli lines at the pool frequencies, not against a
#' programme's own pedigree. A real recycled pool also carries disequilibrium that
#' physical linkage maintains across cycles, and the size of that contribution is not
#' measured anywhere in this book. The tolerance for a real pool must therefore be
#' recalibrated empirically on the programme's own pedigree; the closed forms remain
#' exact statements about the sampling model they are derived under.
#' 
#' ### Step 8 -- Evaluate a proposed change of the pool frequencies {#sec-heterosis-step8}
#' 
#' Steps 4-7 describe the present pool pair. Whether to push the pools further apart
#' is a question about a *change* of frequencies, and neither $F_{ST}$, which does
#' not contain $d$, nor $\mathrm{cov}(d, y^2)$, which describes where the present
#' divergence sits relative to the dominance effects, answers it. The effect of a
#' change on expected heterosis depends, locus by locus, on $d_k$, on the other
#' pool's frequency and on the direction of the change: from @eq-het-expected,
#' $\partial\,\mathbb{E}[H] / \partial p_{Ak} = d_k\,(1 - 2p_{Bk})$, and
#' symmetrically for $p_{Bk}$. At one locus with $d = 1$ and $p_A = 0.6$, moving
#' $p_B$ from 0.90 to 0.95 raises $|y|$ and lowers the F1 heterozygosity from
#' `r round(heterosis_expected(0.6, 0.90, 1), 2)` to
#' `r round(heterosis_expected(0.6, 0.95, 1), 2)`.
#' 
## -----------------------------------------------------------------------------
#| label: chk-het-step8-derivative
# E[H] is linear in pA at fixed pB, so a finite step equals the derivative exactly
step_A <- 0.5 * (1 - pA)
stopifnot(
  isTRUE(all.equal(heterosis_expected(pA + step_A, pB, d) - heterosis_expected(pA, pB, d),
                   sum(d * (1 - 2 * pB) * step_A))),
  abs(0.6 - 0.95) > abs(0.6 - 0.90),
  heterosis_expected(0.6, 0.95, 1) < heterosis_expected(0.6, 0.90, 1))

#' 
#' **Call.** `heterosis_expected()` at the proposed pool frequencies (usage-weighted
#' ones for a crossing plan, @sec-heterosis-step4) and at the current ones, under the
#' $d$ of step 3. For the description of the present state,
#' $\mathrm{cov}(d, y^2)$ with the population divisor alongside
#' $\bar d\,\overline{y^2}$.
#' **Check.** @eq-het-alignment reconstructs the divergence term.
#' **Warning sign.** A proposal to raise $F_{ST}$ justified by the divergence term
#' alone, or by the sign of $\mathrm{cov}(d, y^2)$ alone. Under neutral divergence
#' the shared term pays for all of the divergence term's gain, unit for unit in
#' expectation, and the expected $\sigma^2_{SCA}$ falls at the same time.
#' **Threshold.** None, on $F_{ST}$ or on the covariance: this chapter derives no
#' band. The comparison of the **Call** is conditional on the stated $d$, it is the
#' expectation under random pairing, and the uncertainty of an estimated $d$ is not
#' treated here.
#' 
#' ## What this does not change
#' 
#' :::: {.callout-important}
#' ## The diversity constraint stays additive
#' 
#' Nothing in this chapter reopens the optimisation. $\theta_S$, $GD_T$ and $\alpha$ are
#' computed on molecular coancestry and are functions of the frequencies alone; no
#' dominance term enters them, and @sec-ocs, @sec-combinatorial and @sec-advanced are
#' untouched. The combining-ability split of @sec-heterosis-gca-sca sits outside the
#' constraint for the same reason: it is a statement about the objective, not about
#' the feasible set.
#' 
#' A dominance model changes the **mean-performance ranking**, not the diversity
#' term. @sec-case-study states the same separation from the other side. Do not
#' conflate them, and do not read this chapter as licence to put a heterosis term
#' inside the constraint.
#' ::::
#' 
#' What it does change is the interpretation of the constraint's output. By the
#' two-term identity @eq-het-alignment, the divergence term of a plan's
#' selected lines is $\tfrac{m}{2}[\bar d\,\overline{y^2} + \mathrm{cov}(d, y^2)]$,
#' and $GD_{BS}$ fixes only $\overline{y^2}$. Two plans with the same $\alpha$
#' (against the same reference) and the same $GD_{BS}$ therefore differ in that term
#' by exactly $m/2$ times the difference in their $\mathrm{cov}(d, y^2)$. They need
#' not agree in the shared term either: $\alpha$ fixes the unweighted $GD_T$, whereas
#' the shared term weights $2\bar p_k(1 - \bar p_k)$ by $d_k$, so it differs by $m$
#' times the difference in $\mathrm{cov}(d, 2\bar p(1 - \bar p))$ (all on
#' usage-weighted frequencies, @sec-heterosis-step4, and in the sense of expected
#' heterosis under random re-pairing). Both decompositions are checked in code on two
#' 60-hybrid selections, together with $GD_T = 1 - \theta_S$:
#' 
## -----------------------------------------------------------------------------
#| label: chk-het-plan-split
for (i in list(i_trunc, sel_greedy(ctx, 60, w = 0))) {
  w <- line_weights(i, ctx); g <- gd_partition(i, ctx)
  a <- as.vector(w[["A"]] %*% GLh); b <- as.vector(w[["B"]] %*% GLh)
  s <- (a + b) * (1 - (a + b) / 2)                  # 2 pbar (1 - pbar)
  y2w <- (a - b)^2
  hp_d <- heterosis_partition(a, b, d)
  stopifnot(
    isTRUE(all.equal(g[["GD_T"]], gene_diversity(i, ctx))),
    isTRUE(all.equal(c(mean(s), mean(y2w) / 2), c(g[["GD_T"]], g[["GD_BS"]]))),
    isTRUE(all.equal(hp_d[["divergence"]],
                     ctx$m / 2 * (mean(d) * mean(y2w) + cov_m(d, y2w)))),
    isTRUE(all.equal(hp_d[["shared"]],
                     ctx$m * (mean(d) * g[["GD_T"]] + cov_m(d, s)))))
}

#' 
#' Neither covariance is contained in the
#' partition; only an estimate of $d$ can supply them. How large the differences can be between two
#' *attainable* plans is not measured in this book. The scenario table,
#' @tbl-het-alignment, a factor of `r round(max(al$total)/min(al$total), 2)`
#' between its aligned and anti-aligned rows, does not measure it: it holds one pool pair's frequencies
#' fixed and re-places $d$ across loci, which compares genetic architectures, while
#' a selection plan cannot move $d$ and changes only the selected lines'
#' frequencies, within what the candidate set and the budget on $\alpha$ allow.
#' 
#' ### What it would take to use $d$ {#sec-heterosis-lambda}
#' 
#' @sec-catalogue, later, leaves a weight $\lambda$ undetermined between within- and
#' between-pool diversity and shows that, with expected heterosis as the objective,
#' $\lambda$ is $1/2$ under flat dominance and otherwise $\lambda_d$, a ratio of
#' two weighted means of $d$ (@eq-catalogue-lambda-d). This chapter can say what
#' $\lambda_d$ depends on:
#' 
#' - **$\lambda_d$ depends on $d$ through two covariances.** Each weighted mean of
#'   $d$ in $\lambda_d$ is $\bar d$ plus a covariance divided by a mean, as in
#'   @eq-het-alignment, so $\lambda_d$ is determined by $\mathrm{cov}(d, y^2)$ and
#'   $\mathrm{cov}(d, H_S)$, with $H_{S,k} = p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$ the
#'   within-pool heterozygosity of locus $k$, each relative to $\bar d$, together
#'   with the frequencies. This is algebra. The chapter gives no estimator of either
#'   covariance, or of $\bar d$, that does without per-locus effects, and no
#'   estimator of $d_k$ either (@sec-heterosis-step3).
#' - **Ranking crosses needs more.** $s_{ij}$ is a $d$-weighted inner product between
#'   two specific parents, so it needs the dominance effects locus by locus. This is the
#'   extension @sec-case-study names and the book does not attempt.
#' - **Fitting it needs a factorial, and a testcross file is not one.** The
#'   decomposition is the two-way layout with *identified* rows and columns, and
#'   against a single common tester no SCA is identifiable (@sec-heterosis-step6
#'   counts the degrees of freedom; @sec-mating-connectivity gives the general rank
#'   rule). Programmes that already cross two pools in a partial
#'   factorial for hybrid evaluation have the layout; programmes that testcross
#'   against one inbred tester per pool do not.
#' 
#' ## Where this connects
#' 
#' @sec-subdivided supplied the partition and @sec-catalogue will use it; this chapter
#' supplies the heterosis reading of $GD_{BS}$: with flat dominance it is the
#' divergence term of expected heterosis, and under neutral divergence its gain is
#' paid for out of $GD_T$ in expectation. It is monitored, not minimised, and not a
#' target (@tbl-keystone). @sec-stages Trap 3, later, says not to push $F_{ST}$ up as a target:
#' @sec-heterosis-flat and @sec-heterosis-relocation argue against a high
#' value only, and this chapter derives no lower edge, bounds or procedure.
#' @sec-heterosis-alignment shows what $F_{ST}$ does not contain, $d$.
#' @sec-heterosis-distance closes the loop with the coancestry kernel of
#' @sec-coancestry: under flat dominance, the diversity matrix and the heterosis
#' prediction are the same object.
#' 
#' @sec-genomic-prediction is the chapter this one supplies a missing term to. It
#' predicts breeding values with an additive model on a trait that is additive by
#' construction, and lists specific combining ability among what it does not
#' model. @sec-heterosis-gca-sca is where that term comes from and
#' @sec-heterosis-relocation is what share of the variance in heterosis it holds;
#' both are derived here rather than fitted, because on a simulated $d$ they can be.
#' 
#' It also limits one inference. With $d$ varying over loci, divergence statistics do
#' not fix the expected heterosis of a pool pair: the three scenarios of
#' @sec-heterosis-alignment share every frequency-based statistic and differ in
#' expected heterosis, the aligned total being
#' `r round(max(al$total)/min(al$total), 2)` times the anti-aligned one in the
#' generating model used here, with the tie-breaking of @tbl-het-alignment
#' (@sec-heterosis-alignment gives the range over tie-breakings). That experiment re-places $d$ on one pool pair; it
#' does not vary pool pairs, and which pool crosses well onto which is not studied.
#' Under flat $d$ the expected heterosis of a pair per locus is $1 - \theta_{AB}$
#' (@eq-het-theta-ab), itself a between-pool quantity.
#' 
#' Forward, the alignment result raises a question for the recurrent loop. Drift
#' moves frequencies independently of $d$. Selection on a line's own performance acts
#' through the additive effects only, because an inbred line's dominance contribution
#' is exactly zero (@sec-heterosis-id). If $d$ is drawn independently of the additive
#' effects, of the genotypes selected on and of the non-genetic noise, the frequency
#' changes it produces are independent of $d$; the condition is sufficient, and this
#' chapter does not show it to be necessary. The condition does not hold in the
#' generating model of the loop that @sec-alphasimr runs, where
#' $d_k = \delta_k\,|a_k|$, so per-line selection there can move frequencies in a way
#' that depends on $d$ through that association. Selection on *cross* performance
#' responds to $d$ directly. This suggests that the alignment between divergence and
#' dominance is something each cycle can build or erode rather than a standing asset;
#' it is an inference from the algebra of this chapter, not a result shown in it.
#' Neither $F_{ST}$ nor a single-cycle constraint on $\alpha$ measures it. The loop on a dominance trait is run in @sec-alphasimr, which is the
#' pipeline this chapter's algebra describes. @sec-cycles runs selection under the
#' diversity budget on an additive index, with no dominance in the traits, and so
#' does not test the inference.
