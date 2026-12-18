#' # Sizing a segregating population, F1 to F4 {#sec-sizing}
#' 
# 04-population-sizing -- standalone script of the chapter 04-population-sizing.qmd
# Book: https://ederdbs.github.io/QG/04-population-sizing.html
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
f2 <- read.csv(book_data("f2_results.csv"))
ml <- read.csv(book_data("f2_multilocus.csv"))
# captions below hard-code these values; a change must break the render
stopifnot(f2_opt$seed == 20260828, f2_opt$beta_bulk == 6,
          f2_opt$attrition == 0.15, length(unique(f2$N)) == 20,
          all(range(f2$N) == c(10, 390)),
          all(f2$n_rep[f2$N <= 50] == 40), all(f2$n_rep[f2$N >= 210] == 10))
# closed form of @eq-sizing-n95 and the exact probability it inverts; the opening
# paragraph quotes the plants it needs, as the smallest integer N (ceiling)
n95_closed <- function(k, H = 0.125) log(0.05) / log(1 - ((1 - H) / 2)^k)
P_closed_f <- function(k, N, H = 0.125) 1 - (1 - ((1 - H) / 2)^k)^N
k_ml <- c(3, 5, 8, 10)
N_twin <- c(110, 390)   # grid sizes of the neutral twin; the first is also the reference of D gains
n95_int <- ceiling(n95_closed(k_ml))

#' 
#' @sec-simulating-crosses draws its parent lines "inbred by fiat" (every locus 0
#' or 2) and does not model the selfing path that produces inbred lines. This
#' chapter models that path for one biparental cross, carried F1 -> F2 -> F3 -> F4
#' by selfing, and asks the question every programme has to answer before it
#' plants anything -- **how many plants?** What is sized is the panel of F4 *lines*
#' the cross yields, a line-level object; it is not the hybrid candidate set, which
#' is formed from lines afterwards (@sec-simulating-crosses).
#' 
#' **Where the cross sits in the programme.** In the terms of @tbl-hp-stages,
#' selfing to fixation is the alternative to doubled-haploid induction that A2
#' allows for deriving lines from a within-pool cross (S2); the simulation stops at
#' F4, not at fixation, so the route is the one A2 licenses and the F4 panel is not
#' yet A2's product (its lines carry the residual heterozygosity $H = 0.125$, the
#' fraction of loci at which an F4 plant is heterozygous, SA7; @sec-sizing-connects). The cross simulated
#' here has its two inbred parents fixed for different alleles at every locus
#' (SA2 of @sec-sizing-assumptions). If the two parents belong to different heterotic groups, the panel
#' is a derived population of the kind A3 excludes from the programme's recycling
#' loop (@sec-hp-cycle, @sec-era-programme): a pre-breeding or donor cross, outside
#' A1--A8 (@sec-backcross treats introgression from a donor on its own terms). The
#' chapter sizes selfing-derived lines only: it sizes no doubled-haploid population,
#' although S2 of @tbl-hp-stages is written there for DH induction. Against the
#' labels A1--A8 (listed in @sec-hybrid-programme; @sec-backcross maps all eight),
#' this chapter uses A2 for the parents (SA2), meets A3 only if the cross is
#' within a pool, and departs from A5 (linked markers, SA4) and A8 (own scale); A1
#' and A4 are not used (no heterotic groups or cycles in the simulator), A7 is met
#' (no dominance in the simulator, nor in $D$ and $GD$), and A6, the frozen base, is not used by the simulator either: the
#' only departure from it is stated in @sec-sizing-connects, where the panel is its
#' own base. Which of the two
#' cases applies does not enter any number in this chapter, because the simulator labels
#' ancestry (parent 1 or parent 2) and carries no heterotic-group identity; it
#' decides only whether a panel of this kind belongs to the programme's cycle.
#' 
#' For this simulated cross there is no single optimal $N$: the plants needed depend
#' on what is sized *for* (@sec-sizing-saturation). Two laws carry that result.
#' The diversity retained $D$ is the mean over markers of $2p(1-p)/0.5$ in the panel
#' of F4 lines, so that $D = 1$ when every marker has P1 frequency $p = 1/2$
#' (SA7, `diversity_retained()`). Under single-seed descent (SSD, one seed per plant
#' per generation, SA6) and without distortion, the expected $D$ falls short of 1 by $(1-H)/N$
#' (@eq-sizing-div), with $H$ the F4 heterozygosity (SA7), and in the grid by a floor
#' that more plants did not remove. The
#' plants needed to recover a P2 homozygote at $k$ loci with probability 0.95
#' grow geometrically with $k$: without distortion
#' `r paste(n95_int, collapse = ", ")` plants at $k$ =
#' `r paste(k_ml, collapse = ", ")` (@eq-sizing-n95). The chapter does not rank
#' diversity against recovery by the $N$ at which each "saturates", because that $N$
#' is fixed by the ends of the grid, not by the curve (@sec-sizing-saturation).
#' 
#' ## The simulated space is ancestry, not alleles {#sec-sizing-ancestry}
#' 
#' Each genome position is coded 0 (from parent P1) or 1 (from parent P2). The
#' simulator carries only loci at which the two inbred parents are fixed for
#' different alleles, one allele each, so ancestry identifies the allele.
#' Loci at which the parents share an allele, and multiallelic loci, are not
#' simulated. Throughout this chapter, "allele frequency" means "frequency of P1
#' ancestry". The parents are written P1 and P2; the assumptions of the chapter are
#' labelled SA1 to SA9 ("sizing assumption") so that the two are not confused.
#' 
#' ## The assumptions, one at a time {#sec-sizing-assumptions}
#' 
#' These are the assumptions the numbers rest on. Read them before trusting any of
#' the numbers.
#' 
#' **SA1. Ancestry, not alleles.** As in @sec-sizing-ancestry: loci fixed for different alleles in the two parents, biallelic, coded by ancestry.
#' 
#' **SA2. Parents fully homozygous and fixed for alternative alleles.** Consequently
#' every F1 plant is genetically identical, so the F1 carries one genotype
#' whatever the number of plants.
#' Sizing the F1 is a **logistical** decision, not a genetic one -- unless the
#' parents carry residual heterozygosity, which @sec-sizing-f1 handles.
#' 
#' **SA3. The genetic map.** Ten chromosomes whose lengths (`maize_chr_len`) total
#' `r sum(maize_chr_len)` cM, i.e. $L$ = `r sum(maize_chr_len) / 100` Morgans. The
#' lengths are a model input, not taken from a single published map. Do **not**
#' use map lengths estimated in intermated recombinant inbred lines (RILs) such as
#' the intermated B73 x Mo17 (IBM) population:
#' five generations of intermating B73 x Mo17 produced "nearly a four-fold
#' increase in the genetic map distance" [@lee2002, abstract]. The expansion is the
#' standard junction count [@fisher1954]: a junction is added whenever a crossover
#' falls in a region where the parent is heterozygous. For $g$ random-mating
#' generations after the F2, followed by selfing to fixation, the recursion of SA7
#' gives $(2 + g/2)L$ junctions per haplotype, i.e. $4L$ at $g = 4$ and $4.5L$ at
#' $g = 5$, against $L$ for an F2 haplotype and $2L$ for selfing to fixation
#' without intermating. This is a published result, not this chapter's: the map
#' expansion of a $2^n$-way recombinant inbred population by selfing after $s$
#' intermating generations is $n + (s + 1)(1 - 2^{-n})$ [@teuscher2007, Table 1],
#' which at $n = 1$ and $s = g + 1$ is $(g + 4)/2$, and the expansion at F$_k$ of a
#' two-way RIL by selfing is $2 - (1/2)^{k-2}$ [@broman2012, Table 5]. The
#' chunk `junction-recursion` checks the chapter's recursion against both; it is a check of the
#' code, not a derivation. A "four-fold increase" is baseline dependent:
#' against $L$ the recursion gives 4 and 4.5, against $2L$ it gives 2 and 2.25.
#' The abstract of @lee2002 fixes the baseline of their figure: the increase is
#' relative to the non-intermated population of the same B73 x Mo17 cross (abstract
#' only read). Which of the two baselines above that corresponds to, and whether the
#' generation that produced the F2 is counted as an intermating, is not stated there
#' and was not checked against the full text (UNVERIFIED); this chapter does not
#' settle it. @winkler2003 treat the expected recombination
#' fraction and the map expansion in intermated recombinant inbred populations
#' (abstract only read); the formula is not taken from them. A map expanded
#' in this way overstates the recombination the sized population actually
#' undergoes.
#' 
## -----------------------------------------------------------------------------
#| label: junction-recursion
# recursion of SA7 in units of L: A_2 = 1 (the F2 haplotype) and A_{t+1} = A_t + h_t,
# h_t the heterozygosity of the parent whose meiosis makes generation t + 1.
# g random-mating generations after the F2 keep h = 1/2; each selfing then halves it.
junc_rec <- function(g, nself = Inf) {
  nself <- min(nself, 60)               # the sum over selfings has converged by then
  1 + g * 0.5 + sum(0.5^seq_len(nself))
}
g_chk <- 0:6
stopifnot(isTRUE(all.equal(vapply(g_chk, junc_rec, numeric(1)), 2 + g_chk / 2)),
          # Teuscher & Broman 2007, Table 1, n = 1, s = g + 1
          isTRUE(all.equal(1 + ((g_chk + 1) + 1) * (1 - 2^-1), 2 + g_chk / 2)),
          # Broman 2012, Table 5: F2, F3, F4 of a two-way RIL by selfing
          isTRUE(all.equal(vapply(0:2, function(i) junc_rec(0, i), numeric(1)),
                           2 - 0.5^(2:4 - 2))))

#' 
## -----------------------------------------------------------------------------
#| output: false
map <- build_map(maize_chr_len, spacing_cM = 2)

#' 
#' The 2 cM map built from these lengths has `r length(map[["chr_len"]])`
#' chromosomes, `r map[["m"]]` markers and a total length of
#' `r map[["total_cM"]]` cM (`r map[["total_cM"]] / 100` Morgans).
#' 
#' **SA4. Haldane recombination, no interference,** identical in male and female.
#' The probability of a haplotype switch between adjacent markers $d$ cM apart is
#' $r = 0.5(1 - e^{-2d/100})$ [@haldane1919, eq. 3, p. 304, with $x = d/100$ in morgans]; the first marker of each chromosome
#' gets $r = 0.5$, which produces independent segregation between chromosomes
#' automatically.
#' 
#' *Limitation:* without interference the variance in crossover number is inflated
#' (Poisson). Maize crossovers show positive interference: @falque2009 estimate
#' that about 15% of crossovers (6% to 23% depending on the chromosome) come from a
#' non-interfering pathway and the rest from an interfering one (figures as given in the abstract; the full text was not read). The simulated
#' block-length distribution may therefore have a longer tail than under
#' interference. The map length fixes the mean number of crossovers per meiosis,
#' hence the expected junction count of the recursion in SA7 when every crossover
#' is observed. What interference would change is the joint distribution of
#' crossovers: the junctions lost to double events inside one marker interval (the
#' bias of SA9) and the extent of the region dragged around a distorter (SA5). The
#' size of these effects was not measured here, so the statement that mean block
#' length is unaffected holds for the expected crossover number, not for the
#' marker-observed count or for the drag.
#' 
#' **SA5. Segregation distortion by rejection sampling,** therefore exact rather
#' than approximate, up to a fallback to an unselected meiosis after 60 rejected
#' tries (`max_try`), whose frequency was not measured. Two mechanisms:
#' *gametophytic* (of the Ga1 type, a unilateral cross-incompatibility system with
#' a male (pollen) and a female (silk) component at the Ga1 locus, the pollen
#' component cloned by @zhang2018) acting only on the male gamete, and *zygotic*
#' (hybrid lethality or subvitality) as genotype fitnesses. Because rejection acts on the
#' **whole gamete**, the region linked to the distorter is dragged along -- which
#' is exactly the phenomenon of interest. Distortion is common in maize mapping
#' populations: between 19% and 36% of codominant markers, the highest in B73/Mo17, with three known gametophytic factors as possible
#' causes [@lu2002, abstract]. The three
#' distorters of @tbl-sizing-distorters, their positions and their strengths are model inputs. All
#' three act against P2 ancestry (P1 transmission above 0.5 at the two gametic
#' loci, a reduced P2P2 fitness at the zygotic one). The bin numbers in `label`
#' are placeholders, not mapped positions of the named loci.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-distorters
#| tbl-cap: "The three distorters of `f2_distorters`, the model input of SA5: type, chromosome, position in cM, transmission of the P1 allele through the male gamete (column `k` of `f2_distorters`; gametic distorters only; it is not the number of loci $k$ of @eq-sizing-n95), genotype fitnesses $w_{00}$ (P1P1), $w_{01}$ (heterozygote) and $w_{11}$ (P2P2) (zygotic distorter only), and label. The bin numbers in the label are placeholders, not mapped positions of the named loci."
g <- f2_distorters$type == "gametic"
stopifnot(all(f2_distorters$k[g] > 0.5),
          all(f2_distorters$w11[!g] < f2_distorters$w00[!g]))
knitr::kable(f2_distorters[c("type", "chr", "pos_cM", "k", "w00", "w01", "w11",
                             "label")],
             col.names = c("type", "chromosome", "position (cM)", "P1 transmission (`k`)",
                           "$w_{00}$", "$w_{01}$", "$w_{11}$", "label"),
             row.names = FALSE)

#' 
#' ::: {.callout-warning}
#' ## The distorters are plausible, not measured
#' 
#' In the grid of @sec-sizing-results this is the input whose effect on diversity
#' more plants did not reduce inside the range tested (the distortion gap of @fig-sizing-diversity). No
#' sensitivity to the strengths, positions or number of the distorters was run:
#' every statement in this chapter about distortion -- the gap, "more plants did not reduce
#' the gap", the recovery numbers -- is a statement about this one
#' configuration. Replace `f2_distorters` with
#' your own F2 genotyping data before using any number here to decide field area.
#' :::
#' 
#' **SA6. Five schemes,** all with $H = 0.125$ at F4 (the expectation away from the
#' distorters; the genome-wide mean of the cached grid lies between
#' `r fmt(min(f2$het), 3)` and `r fmt(max(f2$het), 3)`, and the zygotic distorter
#' departs from it locally, @tbl-sizing-verify-distortion) so they are directly
#' comparable: `ssd` (single-seed descent, SSD: one seed per plant per generation --
#' the reference scheme, with no selection by the breeder, whose loss of diversity is
#' the sampling of $N$ plants; the grid runs it with the distorters of SA5 active,
#' so "reference" does not mean distortion-free), `ssd_attr` (SSD with a random loss
#' of `r 100 * f2_opt$attrition`% of plants per generation, standing for vigour,
#' partial sterility or flowering asynchrony; the rate is a scenario parameter,
#' `f2_opt$attrition`, not an empirical estimate), `bulk` (differential seed
#' contribution, a Wright-Fisher model with weights $w_i = e^{\beta(z_i - \bar z)}$
#' where $z_i$ is the share of plant $i$'s genome from P1, which the model takes
#' as the adapted parent, and $\beta$ = `r f2_opt$beta_bulk` (`f2_opt$beta_bulk`)
#' is a model input not estimated from data -- a *phenomenological* model of
#' polygenic natural selection, not a model of adaptation loci; because $w_i$
#' increases with $z_i$, the bulk selects against P2 ancestry by construction),
#' and `syn1`/`syn2` (Syn1, Syn2: one or two random intercrossing cycles in the
#' F2 before the two selfings).
#' 
#' **SA7. The F4 panel is not a RIL panel.** Residual heterozygosity is
#' $H = 0.125$, and that changes every theoretical expectation
#' (@tbl-sizing-f4-identities). Here $H$ is the observed heterozygosity $H_o$ of
#' @sec-hp-popgen -- the fraction of loci at which a plant is heterozygous --
#' averaged over the plants of the panel and over loci; it is not the expected heterozygosity
#' $H_T$, $H_S$ of @sec-subdivided, which is computed from allele frequencies. The last row of @tbl-sizing-f4-identities counts junctions in the sense of @fisher1954: $A_t$ junctions per haplotype in
#' generation $t$, $L$ the map length in Morgans, $h_t$ the heterozygosity of the
#' parent whose meiosis produces generation $t + 1$ (the $H_t$ of @eq-hp-drift is a
#' different quantity, the expected heterozygosity of a set at generation $t$).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-f4-identities
#| tbl-cap: "Theoretical identities for an F4 panel ($H$ = 0.125), $N$ lines per panel, no distortion. Column $c$: the F4 coefficient; column Value in F4: the quantity written with that $c$. The form $0.5/\\sqrt{N}$ for SE($\\hat p$) is the case $H$ = 0 (fully inbred lines, F$_\\infty$). Junction coefficient from `expected_junctions()` on the 2 cM map of SA3, in units of $L$ (Morgans)."
#| echo: false
H <- 0.125
A_F4 <- expected_junctions("ssd", map)[["junctions"]] / (map$total_cM / 100)
knitr::kable(data.frame(
  Quantity = c("Var(dosage per line)", "SE(p_hat)", "Diversity retained D",
               "P(P2 homozygote per locus)", "Junctions per haplotype"),
  Formula = c("(1 - H) / 4", "0.5 sqrt((1 - H) / N)", "1 - (1 - H) / N",
              "(1 - H) / 2", "A_2 = L; A_(t+1) = A_t + L h_t"),
  c = fmt(c((1 - H) / 4, 0.5 * sqrt(1 - H), 1 - H, (1 - H) / 2, A_F4), 5),
  `Value in F4` = c("c", "c / sqrt(N)", "1 - c / N", "c", "c L"),
  check.names = FALSE))

#' 
#' The diversity row of @tbl-sizing-f4-identities is the identity used
#' throughout the chapter. Let $p_j \in [0, 1]$ be the frequency of P1 ancestry at
#' marker $j = 1, \dots, m$ in a panel of $N$ F4 lines, one per F2 plant, and
#' $D = m^{-1} \sum_j 2 p_j (1 - p_j) / 0.5 \in [0, 1]$ the diversity retained
#' (`diversity_retained()`), with the frequency base the panel itself. Without
#' distortion and without selection (`ssd`),
#' $$
#' \mathrm{E}[D] = 1 - \frac{1 - H}{N},
#' $$ {#eq-sizing-div}
#' with $H$ = 0.125 the F4 heterozygosity of SA7 and the expectation taken over
#' replicate populations. @sec-sizing-verify checks it by simulation; it was not
#' derived in full here, only by the following argument at $p_0 = 1/2$. There
#' $\mathrm{E}[D] = 1 - 4\,\mathrm{Var}(\hat p)$ and, for $N$ independent F4 lines,
#' $\mathrm{Var}(\hat p) = (1 - H)/(4N)$ (first row of @tbl-sizing-f4-identities).
#' The lines are independent because each descends from its own F2 plant by selfing
#' alone, and the factor $(1 - H)$ appears because a line heterozygous at a locus
#' contributes the dosage 1/2 and not 0 or 1, which lowers the variance of its
#' dosage from 1/4 to $(1 - H)/4$. At $H = 0$ this is the $1/n$ loss of @eq-hp-drift for a pool of $n$ = $N$ doubled
#' haploid lines, each passing one gamete (@sec-hp-popgen), and the same sampling
#' factor as the finite-set bias of @sec-baseline. What the factor $(1 - H)$ adds is
#' that the one-step loss $1/n_{gam}$ of @eq-hp-drift equals $(1 - H)/N$ when
#' $n_{gam} = N/(1 - H)$: a heterozygous line carries both ancestries at a locus, so
#' $n_{gam}$ rises from $N$ at $H = 0$ to $2N$ at $H = 1/2$. This is an equivalence of
#' the sampling variance of $\hat p$, not a Wright effective size.
#' 
#' **SA8. The standard error is estimated between replicates,** not between markers.
#' This is essential: linked markers are strongly autocorrelated, so the spread
#' across markers within one replicate is not an estimator of sampling error.
#' 
#' **SA9. What is not modelled,** and therefore cannot be answered here: deliberate
#' artificial selection, quantitative trait locus (QTL) architecture, phenotypic inbreeding depression,
#' mutation (irrelevant on this timescale), and structural variation. If you know
#' there is a large inversion between your parents, zero the recombination rate
#' over that interval in `build_map()`.
#' 
#' *Known bias:* a junction is counted only as a change of ancestry between
#' adjacent markers, so two junctions inside the same marker interval cancel and
#' the simulated count is biased downward. Its size at the grid's spacing and at
#' 1 cM is measured in @sec-sizing-verify.
#' 
#' ## Verifying the identities live {#sec-sizing-verify}
#' 
#' The theory of @sec-sizing-assumptions is not decoration -- it is checkable, and the simulator is only
#' trustworthy if it reproduces it. The heterozygosity and diversity checks
#' (@tbl-sizing-verify-het, @tbl-sizing-verify-diversity) run on a 10 cM map with
#' distortion switched off, so the neutral expectations apply exactly. The
#' junction checks do not share that setup: @tbl-sizing-verify-junctions uses the
#' cached grid (2 cM map, distortion active), and @tbl-sizing-verify-spacing uses
#' live neutral panels on 2 cM and 1 cM maps; each caption states its setup.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-verify-het
#| tbl-cap: "Mean per-plant heterozygosity, F1 to F4, in one live lineage of 400 plants (10 cM map, distortion off, seed 4); s.e. is the standard error between plants; H_expected is $(1/2)^{t-1}$ for generation F$_t$."
map10 <- build_map(maize_chr_len, spacing_cM = 10)
neutral <- make_distortion(map10, NULL, active = FALSE)

set.seed(4)  # one draw: a single F1 -> F4 lineage of 400 plants
F1 <- make_F1(map10, 400)
F2 <- cross_indices(F1, 1:400, 1:400, map10, neutral)
F3 <- cross_indices(F2, 1:400, 1:400, map10, neutral)
F4 <- cross_indices(F3, 1:400, 1:400, map10, neutral)

stopifnot(ncol(F4$H1) == 400)  # "400 plants" in the caption
het_chk <- do.call(rbind, lapply(list(F1, F2, F3, F4), function(P) {
  h <- colMeans(P$H1 != P$H2)          # per-plant heterozygosity
  c(H_observed = mean(h), se = stats::sd(h) / sqrt(length(h)))
}))
het_chk <- data.frame(generation = c("F1", "F2", "F3", "F4"), het_chk,
                      H_expected = c(1, 0.5, 0.25, 0.125))
# tolerance: 4 standard errors between plants (the F1 has none)
stopifnot(all(abs(het_chk$H_observed - het_chk$H_expected) <=
              pmax(4 * het_chk$se, 1e-12)))
# F4 rows of @tbl-sizing-f4-identities on the same 400 plants: per-plant means over loci
# of the squared deviation of the dosage from 1/2 (Var(dosage) = (1 - H) / 4 at p = 1/2)
# and of the P2 homozygote indicator ((1 - H) / 2); 4 s.e. between plants
dos <- (F4$H1 + F4$H2) / 2
id_chk <- data.frame(
  quantity = c("Var(dosage)", "P(P2 homozygote)"),
  observed = c(mean(colMeans((dos - 0.5)^2)), mean(colMeans(F4$H1 == 1 & F4$H2 == 1))),
  se = c(stats::sd(colMeans((dos - 0.5)^2)), stats::sd(colMeans(F4$H1 == 1 & F4$H2 == 1))) /
       sqrt(ncol(dos)),
  expected = c((1 - 0.125) / 4, (1 - 0.125) / 2))
stopifnot(all(abs(id_chk$observed - id_chk$expected) <= 4 * id_chk$se))
knitr::kable(fmt(het_chk, 4),
             col.names = c("generation", "H_observed", "s.e.", "H_expected"))

#' 
#' Heterozygosity halves (@tbl-sizing-verify-het) at every selfing, within four between-plant standard
#' errors. On the same F4 plants the chunk also asserts, within four such standard errors, the
#' variance of the dosage (`r fmt(id_chk$observed[1], 4)`, s.e. `r fmt(id_chk$se[1], 4)`, against
#' `r fmt(id_chk$expected[1], 4)`) and the frequency of the P2 homozygote
#' (`r fmt(id_chk$observed[2], 4)`, s.e. `r fmt(id_chk$se[2], 4)`, against `r fmt(id_chk$expected[2], 4)`),
#' two rows of @tbl-sizing-f4-identities that the replicate-mean check of @tbl-sizing-verify-diversity does not touch (the SE row is the first divided by $\sqrt{N}$ for independent lines). The diversity identity is an expectation over replicate populations,
#' so @tbl-sizing-verify-diversity checks @eq-sizing-div on the replicate mean,
#' again against four standard errors:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-verify-diversity
#| tbl-cap: "Diversity retained $D$ in neutral SSD panels (10 cM map, distortion off), 100 live replicate populations per $N$ (seed 5 + $N$). D_mean and D_sd: mean and s.d. between replicates; D_expected: @eq-sizing-div; z: (D_mean - D_expected) / (D_sd / 10)."
n_rep_chk <- 100
stopifnot(n_rep_chk == 100)  # "100 replicate populations" and "D_sd / 10" in the caption
check <- do.call(rbind, lapply(c(20, 50, 100, 200), function(N) {
  set.seed(5 + N)
  D <- replicate(n_rep_chk,
                 diversity_retained(panel_freq(run_scheme("ssd", N, map10,
                                                          neutral, f2_opt))))
  data.frame(N = N, D_mean = mean(D), D_sd = stats::sd(D),
             D_expected = 1 - (1 - 0.125) / N)
}))
check$z <- (check$D_mean - check$D_expected) / (check$D_sd / sqrt(n_rep_chk))
stopifnot(all(abs(check$z) < 4))
knitr::kable(fmt(check, 4))

#' 
#' With `r n_rep_chk` replicate populations per $N$ the largest standardised
#' deviation of the mean from @eq-sizing-div is `r fmt(max(abs(check$z)), 2)`
#' standard errors.
#' 
#' Every check above is neutral. The distortion engine, on which the grid results
#' depend, is checked at the three distorters against the exact one-locus recursion
#' of SA5 (@tbl-sizing-verify-distortion). Take P2 dose 0, 1, 2 as the genotype
#' class. A heterozygous parent selfs to P1P1, heterozygote, P2P2 in proportions
#' $(k/2,\ 1/2,\ (1-k)/2)$, where $k$ is the P1 transmission through the male gamete
#' (female 1/2; $k$ = 0.5 is neutral). At a zygotic distorter the proportions are
#' multiplied by the genotype fitnesses and renormalised **within the offspring of
#' each parent**, because the simulator redraws the zygote of the same parent until it
#' is accepted. Starting from an F1 heterozygote and selfing three times gives the F4
#' class frequencies; the check is at the marker of each distorter, where linkage
#' does not matter.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-verify-distortion
#| tbl-cap: "F4 genotype classes at the marker of each distorter of @tbl-sizing-distorters: the exact one-locus recursion of the text against 100 live SSD populations of 100 F2 plants each (2 cM map, distortion active, seed 31). P2P2 and H: proportion of P2 homozygotes and of heterozygotes among F4 lines; columns P2P2_exact and H_exact: the recursion; P2P2_sim and H_sim: mean over the 100 populations; P2P2_se and H_se: standard error between the 100 populations; z_P2P2 and z_H: (sim - exact) / s.e. Without distortion the exact values are 0.4375 and 0.125."
f4_exact <- function(k = 0.5, w = c(1, 1, 1)) {
  o <- c(k / 2, 0.5, (1 - k) / 2) * w; o <- o / sum(o)  # offspring of a heterozygote
  f <- c(0, 1, 0)                                         # F1
  for (s in 1:3) f <- c(f[1] + f[2] * o[1], f[2] * o[2], f[3] + f[2] * o[3])
  c(P2P2 = f[3], H = f[2])
}
stopifnot(isTRUE(all.equal(f4_exact(), c(P2P2 = (1 - 0.125) / 2, H = 0.125))))
ex_d <- rbind(f4_exact(k = f2_distorters$k[1]),
              f4_exact(w = unlist(f2_distorters[2, c("w00", "w01", "w11")])),
              f4_exact(k = f2_distorters$k[3]))
mapd  <- build_map(maize_chr_len, spacing_cM = 2)
distd <- make_distortion(mapd, f2_distorters, active = TRUE)
idxd  <- vapply(seq_len(nrow(f2_distorters)), function(i)
                  marker_index(mapd, f2_distorters$chr[i], f2_distorters$pos_cM[i]),
                integer(1))
n_dv <- 100
stopifnot(n_dv == 100)   # "100 live SSD populations" in the caption
set.seed(31)
sim_d <- t(replicate(n_dv, {
  pop <- run_scheme("ssd", 100, mapd, distd, f2_opt)
  c(rowMeans(pop$H1[idxd, ] == 1 & pop$H2[idxd, ] == 1),   # per distorter, over lines
    rowMeans(pop$H1[idxd, ] != pop$H2[idxd, ]))
}))
ver_d <- data.frame(distorter = f2_distorters$label,
                    P2P2_exact = ex_d[, "P2P2"], P2P2_sim = colMeans(sim_d)[1:3],
                    P2P2_se = apply(sim_d[, 1:3], 2, stats::sd) / sqrt(n_dv),
                    H_exact = ex_d[, "H"], H_sim = colMeans(sim_d)[4:6],
                    H_se = apply(sim_d[, 4:6], 2, stats::sd) / sqrt(n_dv))
ver_d$z_P2P2 <- (ver_d$P2P2_sim - ver_d$P2P2_exact) / ver_d$P2P2_se
ver_d$z_H    <- (ver_d$H_sim - ver_d$H_exact) / ver_d$H_se
stopifnot(all(abs(c(ver_d$z_P2P2, ver_d$z_H)) < 4))   # 4 standard errors
knitr::kable(fmt(ver_d, 4))

#' 
#' The largest standardised deviation of the simulated class frequency from the exact
#' recursion is `r fmt(max(abs(c(ver_d$z_P2P2, ver_d$z_H))), 2)` standard errors over
#' these six comparisons. Two consequences for the rest of the chapter. A gametic
#' distorter leaves the heterozygosity of F4 at its locus at 0.125 and changes only the
#' proportion of P2 homozygotes (`r fmt(ex_d[1, "P2P2"], 3)` and
#' `r fmt(ex_d[3, "P2P2"], 3)` against 0.4375): selfing a heterozygote gives a heterozygote
#' with probability 1/2 whatever $k$. The zygotic distorter raises the heterozygosity of
#' F4 at its locus to `r fmt(ex_d[2, "H"], 3)`, so $H$ = 0.125 of @tbl-sizing-f4-identities
#' is an expectation for loci without a distorter, and @eq-sizing-div is a neutral
#' expression. This is one check of the engine at one-locus resolution, on 100 populations
#' of 100 plants; the drag around a distorter, the part that needs linkage, was not
#' checked against an exact result.
#' 
#' Map expansion is an algebraic prediction (@tbl-sizing-expected-junctions):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-expected-junctions
#| tbl-cap: "Expected junctions per haplotype and the corresponding mean block length after SSD, Syn1 and Syn2, from the recursion of @tbl-sizing-f4-identities (`expected_junctions()`, 2 cM map of SA3, no distortion)."
Lm <- map$total_cM / 100
ej <- rbind(SSD  = expected_junctions("ssd",  map),
            Syn1 = expected_junctions("syn1", map),
            Syn2 = expected_junctions("syn2", map))
# against the recursion of SA3 (F4 = two selfings after g random-mating generations)
stopifnot(isTRUE(all.equal(unname(ej[, "junctions"]) / Lm,
                           vapply(0:2, junc_rec, numeric(1), nself = 2))),
          isTRUE(all.equal(diff(unname(ej[, "junctions"])), rep(Lm / 2, 2))))
knitr::kable(data.frame(rownames(ej), fmt(ej, 2), row.names = NULL),
             col.names = c("Scheme", "junctions per haplotype", "mean block length (cM)"))

#' 
#' Each Syn cycle adds only
#' `r fmt((expected_junctions("syn1", map)[["junctions"]] - expected_junctions("ssd", map)[["junctions"]]) / Lm, 2)`$L$
#' junctions, not $1.0L$. The extra meiosis creates a junction only where the
#' parent is heterozygous, and $H = 0.5$ at the F2/Syn stage. Budgeting an
#' intercrossing cycle as "one more map length of recombination" overstates what
#' it buys by a factor of two.
#' 
#' The prediction is checked against the simulated junction counts of the cached
#' grid (2 cM markers, distortion active; mean of `junctions_per_hap()` over 20
#' lines per replicate, pooled over the replicates of all `r length(unique(f2$N))`
#' values of $N$; @tbl-sizing-verify-junctions):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-verify-junctions
#| tbl-cap: "Junctions per haplotype, recursion against the cached grid (`regenerate.R f2size`, 2 cM map, distortion active). n_rep: replicate populations pooled over all grid $N$; expected: `expected_junctions()` (SSD recursion for ssd, ssd_attr and bulk); simulated: replicate-weighted mean of `junctions_per_hap()`; deficit_pct: 100 (simulated / expected - 1), in %; se_pct: standard error of deficit_pct from the scatter of the 20 grid means about the weighted mean, $\\hat\\sigma^2 = \\sum_i n_i (x_i - \\bar x)^2/19$, s.e. $= \\hat\\sigma/\\sqrt{\\sum_i n_i}$ (the cache stores no per-replicate junction counts; junctions per haplotype do not depend on $N$ by construction, so the 20 means are replicates of one quantity)."
jd <- do.call(rbind, lapply(unique(f2$scheme), function(s) {
  d <- f2[f2$scheme == s, ]
  e <- expected_junctions(if (s %in% c("syn1", "syn2")) s else "ssd",
                          map)[["junctions"]]
  o <- stats::weighted.mean(d$junc, d$n_rep)
  v <- sum(d$n_rep * (d$junc - o)^2) / (nrow(d) - 1)   # between-grid-point scatter
  data.frame(scheme = s, n_rep = sum(d$n_rep), expected = e,
             simulated = o, deficit_pct = 100 * (o / e - 1),
             se_pct = 100 * sqrt(v / sum(d$n_rep)) / e)
}))
stopifnot(all(jd$deficit_pct < 0),
          all(diff(jd$deficit_pct[match(c("ssd", "syn1", "syn2"),
                                        jd$scheme)]) < 0))
knitr::kable(fmt(jd, 2))

#' 
## -----------------------------------------------------------------------------
#| include: false
jds <- function(s) jd[jd$scheme == s, ]
z_ord <- c(syn1 = (jds("ssd")$deficit_pct - jds("syn1")$deficit_pct) /
                  sqrt(jds("ssd")$se_pct^2 + jds("syn1")$se_pct^2),
           syn2 = (jds("syn1")$deficit_pct - jds("syn2")$deficit_pct) /
                  sqrt(jds("syn1")$se_pct^2 + jds("syn2")$se_pct^2))
stopifnot(all(z_ord > 2))   # the ordering SSD > Syn1 > Syn2 of the deficit is resolved

#' 
#' Every scheme counts fewer junctions than predicted:
#' `r fmt(jds("ssd")$deficit_pct, 1)`% (s.e. `r fmt(jds("ssd")$se_pct, 1)`) for SSD,
#' `r fmt(jds("syn1")$deficit_pct, 1)`% (`r fmt(jds("syn1")$se_pct, 1)`) and
#' `r fmt(jds("syn2")$deficit_pct, 1)`% (`r fmt(jds("syn2")$se_pct, 1)`) for one and two intercrossing
#' cycles. This is the known bias of SA9, and it is larger than the single-meiosis
#' Haldane deficit at 2 cM, $r/d - 1$ =
#' `r fmt(100 * (0.5 * (1 - exp(-0.04)) / 0.02 - 1), 1)`%. The inference is that
#' the deficit grows with the number of junctions accumulated before the count,
#' because junctions laid down by different meioses inside one interval also
#' cancel; the cached grid supports it only through the ordering SSD, Syn1, Syn2
#' (consecutive differences of `r fmt(z_ord[["syn1"]], 1)` and
#' `r fmt(z_ord[["syn2"]], 1)` standard errors), not through a separate test. The bulk departs further than SSD, and the
#' recursion does not model selection on ancestry, so its row is not a test of the
#' recursion.
#' 
#' A finer map shortens the junction-count deficit, but it was not shown to remove
#' it at 1 cM. The deficit is measured on 20 independent
#' neutral SSD panels of 500 lines per spacing, all lines counted
#' (@tbl-sizing-verify-spacing):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-verify-spacing
#| tbl-cap: "Junction-count deficit against `expected_junctions()` at 2 cM and 1 cM marker spacing: 20 independent neutral SSD panels of 500 lines per spacing (seeds 1100 + panel index at 2 cM, 1200 + panel index at 1 cM). mean_pct, sd_pct and se_pct: mean, standard deviation between panels and standard error of the mean over the 20 panels, of the deficit 100 (simulated / expected - 1), in %; panels_below_0: panels with a negative deficit."
n_pan <- 20
stopifnot(n_pan == 20)  # "20 independent ... panels" in the caption
spacing_chk <- do.call(rbind, lapply(c(2, 1), function(sp) {
  m  <- build_map(maize_chr_len, spacing_cM = sp)
  nn <- make_distortion(m, NULL, active = FALSE)
  e  <- expected_junctions("ssd", m)[["junctions"]]
  d  <- vapply(seq_len(n_pan), function(i) {
    set.seed(if (sp == 2) 1100 + i else 1200 + i)
    pop <- run_scheme("ssd", 500, m, nn, f2_opt)
    100 * (junctions_per_hap(pop, m, n_lines = 500) / e - 1)
  }, numeric(1))
  data.frame(spacing_cM = sp, mean_pct = mean(d), sd_pct = stats::sd(d),
             se_pct = stats::sd(d) / sqrt(n_pan), panels_below_0 = sum(d < 0))
}))
knitr::kable(fmt(spacing_chk, 2))

#' 
## -----------------------------------------------------------------------------
#| include: false
sp2 <- spacing_chk[spacing_chk$spacing_cM == 2, ]
sp1 <- spacing_chk[spacing_chk$spacing_cM == 1, ]
se_sp_diff <- sqrt(sp2$se_pct^2 + sp1$se_pct^2)
stopifnot(sp1$mean_pct < 0, sp1$mean_pct > sp2$mean_pct)  # "reduced but not removed"
# "no effect of distortion that the replication can resolve": under 2 s.e.
stopifnot(abs(sp2$mean_pct - jds("ssd")$deficit_pct) /
            sqrt(sp2$se_pct^2 + jds("ssd")$se_pct^2) < 2)

#' 
#' At 1 cM the mean deficit is
#' `r fmt(sp1$mean_pct, 1)`% (standard error `r fmt(sp1$se_pct, 1)`% over
#' `r n_pan` panels; `r sp1$panels_below_0` of the `r n_pan` panels are below zero),
#' against `r fmt(sp2$mean_pct, 1)`% at 2 cM (standard error
#' `r fmt(sp2$se_pct, 1)`%). The difference is
#' `r fmt(sp1$mean_pct - sp2$mean_pct, 1)` percentage points (s.e.
#' `r fmt(se_sp_diff, 1)`). The deficit is reduced but not removed by the finer
#' map in these panels; a spacing at which the count is unbiased within the
#' between-panel s.d. was not looked for. The 2 cM mean of these neutral panels
#' (`r fmt(sp2$mean_pct, 1)`%) lies within
#' `r fmt(abs(sp2$mean_pct - jds("ssd")$deficit_pct), 1)` percentage
#' points of the distortion-active grid row of @tbl-sizing-verify-junctions
#' (`r fmt(jds("ssd")$deficit_pct, 1)`%), against a standard error of that difference of
#' `r fmt(sqrt(sp2$se_pct^2 + jds("ssd")$se_pct^2), 1)` percentage points
#' (`r fmt(abs(sp2$mean_pct - jds("ssd")$deficit_pct) / sqrt(sp2$se_pct^2 + jds("ssd")$se_pct^2), 1)`
#' standard errors); this shows no effect of distortion on the count that
#' the replication can resolve, and is not a test of one (the grid pools 20-line
#' samples from many sizes of $N$, the panels are 500 lines at one).
#' 
#' ## The results {#sec-sizing-results}
#' 
#' The full grid -- five schemes, `r length(unique(f2$N))` population sizes,
#' adaptive replication -- takes several minutes and is shipped precomputed.
#' @tbl-sizing-ssd-grid gives its SSD rows at ten of those sizes.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-ssd-grid
#| tbl-cap: "SSD, the reference scheme without selection, at ten of the twenty grid sizes $N$ (F2 plants); cached grid (`regenerate.R f2size`, 2 cM map, distortion active, seed 20260828). Column n_rep: independent F1-to-F4 populations per $N$ (40 at $N \\leq$ 50, falling to 10 from $N$ = 210). Every other column is a mean over those replicates; s.d.($D$) is between replicates; skewed genome is the percentage of markers with $\\lvert p - 0.5 \\rvert > 0.15$ (`skew_fraction()`); $p$ is the P1 ancestry frequency; N equivalent is $N_{eq} = (1 - H)/(1 - D)$, a communication device defined, with its limits, in @wrn-sizing-neq."
#| echo: false
ssd <- f2[f2$scheme == "ssd", ]
sel <- ssd[ssd$N %in% c(10, 30, 50, 70, 90, 110, 150, 190, 290, 390), ]
knitr::kable(data.frame(
  N = sel$N,
  n_rep = sel$n_rep,
  D = fmt(sel$div, 3),
  `s.d.(D)` = fmt(sel$div_sd, 4),
  `SE(p_hat)` = fmt(sel$se_p, 3),
  `skewed genome (%)` = fmt(100 * sel$skew, 1),
  `min(p, 1-p)` = fmt(sel$pmin, 3),
  `N equivalent` = fmt(sel$n_eq, 0),
  check.names = FALSE))

#' 
#' ### Diversity stays below the distortion-free curve at every N tested
#' 
#' @fig-sizing-diversity plots $D$ for the five schemes against the
#' distortion-free expectation.
#' 
## -----------------------------------------------------------------------------
#| label: fig-sizing-diversity
#| fig-cap: "Diversity retained $D$ (dimensionless, 1 = no loss) in the F4 panel against the number of F2 plants $N$, for the five schemes of SA6 (bulk at $\\beta$ = 6, attrition 15%). Each point is the mean over 10 to 40 replicate populations (more at small $N$; counts per $N$ for SSD in @tbl-sizing-ssd-grid); no error bars are drawn. The vertical axis spans the whole range of the data. Cached grid (`regenerate.R f2size`, 2 cM map, distortion active, seed 20260828). Dashed: the distortion-free expectation @eq-sizing-div for SSD, $H$ = 0.125; it is drawn against all five schemes for reference, and it is the expectation of none of the other four (ssd_attr holds fewer lines, bulk samples with replacement, Syn1 and Syn2 add random mating)."
#| fig-alt: "Line chart of diversity retained, from about 0.74 to 1, against number of F2 plants from 10 to 390, one line per scheme (ssd, ssd_attr, bulk, syn1, syn2) and a dashed distortion-free curve lying above them; the bulk line is lowest, 0.74 at 10 plants."
schemes <- unique(f2$scheme)
stopifnot(round(min(f2$div), 2) == 0.74, round(min(f2$div[f2$N == 10]), 2) == 0.74,
          f2$scheme[which.min(f2$div)] == "bulk")  # values in the alt text
stopifnot(all(f2$div < 1 - 0.875 / f2$N))  # heading: below the curve, all schemes, every N
# scheme colours: neutral, distinct from the pool A/B colours of book_pal
cols <- c(ssd = book_pal[["ink"]], ssd_attr = book_pal[["mid"]],
          bulk = "#762a83", syn1 = "#1b7837", syn2 = "#7fbf7b")
plot(NA, xlim = range(f2$N), ylim = c(min(f2$div), 1.0),
     xlab = expression(N[F2]~"plants"), ylab = "diversity retained, D")
grid()
for (s in schemes) {
  d <- f2[f2$scheme == s, ]
  lines(d$N, d$div, type = "b", pch = 19, cex = 0.6, col = cols[s], lwd = 1.8)
}
curve(1 - 0.875 / x, add = TRUE, lty = 2, col = "grey30", lwd = 1.5)
legend("bottomright", c(schemes, "theory, no distortion"),
       col = c(cols[schemes], "grey30"), lwd = c(rep(1.8, length(schemes)), 1.5),
       lty = c(rep(1, length(schemes)), 2), pch = c(rep(19, length(schemes)), NA),
       bty = "n", cex = 0.8)

#' 
## -----------------------------------------------------------------------------
#| echo: false
ssd  <- ssd[order(ssd$N), ]
Nmax <- max(ssd$N)
gap  <- (1 - 0.875 / ssd$N) - ssd$div
# 1 - D = a + c / N, weighted least squares with weights n_rep / s^2 (s the
# between-replicate s.d. of D, taken as known); s.e. from those known variances
w_ld  <- ssd$n_rep / ssd$div_sd^2
X_ld  <- cbind(1, 1 / ssd$N)
ab    <- stats::coef(stats::lm(I(1 - ssd$div) ~ I(1 / ssd$N), weights = w_ld))
ab_se <- sqrt(diag(solve(crossprod(X_ld, w_ld * X_ld))))

#' 
#' At the largest $N$ tested (`r Nmax`), SSD retains $D$ =
#' `r fmt(ssd$div[ssd$N == Nmax], 4)` (s.d. `r fmt(ssd$div_sd[ssd$N == Nmax], 4)`
#' over `r ssd$n_rep[ssd$N == Nmax]` replicates), and the curve is still rising:
#' $D$ gains `r fmt(ssd$div[ssd$N == Nmax] - ssd$div[ssd$N == N_twin[1]], 4)` from
#' $N$ = `r N_twin[1]` to $N$ = `r Nmax`. Across the `r nrow(ssd)` grid points the gap
#' between the distortion-free expectation and the SSD mean lies between
#' `r fmt(min(gap), 4)` and `r fmt(max(gap), 4)`. Because the neutral loss is
#' $(1 - H)/N$, the loss in the grid was described by $1 - D = a + c/N$, fitted to
#' the 20 SSD means by weighted least squares (weights $n_{rep}/s^2$, $s$ the
#' between-replicate s.d. of $D$ at that $N$, treated as known although it is
#' estimated from 10 to 40 replicates, so the standard errors are too small). The form was chosen after the gap was seen to
#' be nearly constant, and no other was compared. The fit gives $a$ = `r fmt(ab[[1]], 4)` (s.e. `r fmt(ab_se[[1]], 5)`)
#' and $c$ = `r fmt(ab[[2]], 3)` (s.e. `r fmt(ab_se[[2]], 3)`), against the neutral
#' $c = 1 - H$ = 0.875, `r fmt((ab[[2]] - 0.875) / ab_se[[2]], 1)` standard errors
#' away. Read as a description of this grid: the part of the loss that falls as $1/N$ is
#' indistinguishable from the neutral one, and on top of it sits a constant of about
#' `r fmt(ab[[1]], 4)` that more plants did not reduce between $N$ = `r min(ssd$N)` and
#' `r Nmax`. That constant is an extrapolation of the fit to infinite $N$, beyond the
#' grid, and it rests on the form above; it is not a measured limit of $D$.
#' 
#' The gap is attributed to distortion by a neutral twin on the same 2 cM map:
#' 20 live populations of SSD with distortion switched off, at two grid
#' sizes (@tbl-sizing-twin).
#' 
## -----------------------------------------------------------------------------
#| include: false
a_rows <- f2[f2$scheme == "ssd_attr", ]
im <- match(a_rows$N, ssd$N)
attr <- data.frame(N = a_rows$N, div = a_rows$div,
                   div_ssd = ssd$div[im],
                   pred = 0.875 / a_rows$n_final - 0.875 / a_rows$N,
                   se = sqrt(a_rows$div_sd^2 / a_rows$n_rep +
                             ssd$div_sd[im]^2 / ssd$n_rep[im]))
attr_sum <- sum(attr$div_ssd - attr$div)
attr_se  <- sqrt(sum(attr$se^2))   # s.e. of the summed difference, independent means
attr_pt  <- attr$pred / (attr$div_ssd - attr$div)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-twin
#| tbl-cap: "Neutral twin of the SSD grid rows: diversity retained $D$ at $N$ = 110 and 390 F2 plants, 2 cM map, 20 live replicate populations per $N$ with distortion off (seed 2100 + $N$), against the distortion-active cached grid rows. D_neutral and se_neutral: mean and standard error between the 20 populations; D_expected: @eq-sizing-div; gap_neutral = D_expected - D_neutral; D_grid, se_grid and gap_grid: the cached SSD row (distortion active), its standard error (between-replicate s.d. / $\\sqrt{n_{rep}}$) and D_expected - D_grid."
n_twin <- 20
stopifnot(n_twin == 20)  # "20 live replicate populations" in the caption
stopifnot(identical(N_twin, c(110, 390)))  # "N = 110 and 390" in the caption
map2 <- build_map(maize_chr_len, spacing_cM = 2)
neutral2 <- make_distortion(map2, NULL, active = FALSE)
twin <- do.call(rbind, lapply(N_twin, function(N) {
  set.seed(2100 + N)
  D <- replicate(n_twin, diversity_retained(panel_freq(
    run_scheme("ssd", N, map2, neutral2, f2_opt))))
  Dx <- 1 - 0.875 / N
  Dg <- ssd$div[ssd$N == N]
  data.frame(N = N, D_neutral = mean(D), se_neutral = stats::sd(D) / sqrt(n_twin),
             D_expected = Dx, gap_neutral = Dx - mean(D),
             D_grid = Dg,
             se_grid = ssd$div_sd[ssd$N == N] / sqrt(ssd$n_rep[ssd$N == N]),
             gap_grid = Dx - Dg)
}))
knitr::kable(fmt(twin, 5))

#' 
#' At $N$ = `r N_twin[1]` and `r N_twin[2]` the neutral gap is
#' `r fmt_sci(twin$gap_neutral[1])` and `r fmt_sci(twin$gap_neutral[2])`
#' (standard errors of the mean `r fmt_sci(twin$se_neutral[1])` and
#' `r fmt_sci(twin$se_neutral[2])`), against
#' `r fmt_sci(twin$gap_grid[1])` and `r fmt_sci(twin$gap_grid[2])` with distortion
#' active (standard errors `r fmt_sci(twin$se_grid[1])` and `r fmt_sci(twin$se_grid[2])`),
#' i.e. `r fmt(100 * twin$gap_neutral[1] / twin$gap_grid[1], 0)`% and
#' `r fmt(100 * twin$gap_neutral[2] / twin$gap_grid[2], 0)`% of it; these two
#' percentages come from one set of 20 populations per size (the seed is fixed
#' before the draw and was not changed) and carry the standard errors just given. The
#' interpretation is that, at these two sizes, the gap is the
#' **segregation distortion**: the departure from @eq-sizing-div without it is
#' small against the gap and, at $N$ = `r N_twin[1]`, within
#' `r fmt(abs(twin$gap_neutral[1]) / twin$se_neutral[1], 1)` standard errors of zero; the
#' other grid sizes were not run neutral. The fit of $1 - D = a + c/N$ found no $1/N$ part of the
#' gap distinguishable from the neutral one, so adding plants in this range bought
#' drift protection and no detectable distortion protection, for this one distorter
#' configuration (SA5). How the gap behaves beyond $N$ =
#' `r Nmax` was not measured.
#' 
#' `ssd_attr` is plotted against $N$ F2 plants, but its F4 panel holds only
#' `r fmt(100 * min(f2$n_final[f2$scheme == "ssd_attr"] / f2$N[f2$scheme == "ssd_attr"]), 0)`%
#' to
#' `r fmt(100 * max(f2$n_final[f2$scheme == "ssd_attr"] / f2$N[f2$scheme == "ssd_attr"]), 0)`%
#' of $N$ lines after two attrition losses of `r 100 * f2_opt$attrition`%. Summed
#' over the grid, the difference in $D$ between SSD and `ssd_attr` at equal $N$ is
#' `r fmt(attr_sum, 4)` (s.e. `r fmt(attr_se, 4)`), and @eq-sizing-div evaluated at the
#' smaller number of lines (`r fmt(sum(attr$pred), 4)`) accounts for
#' `r fmt(100 * sum(attr$pred) / attr_sum, 0)`% of it (the residual is
#' `r fmt((attr_sum - sum(attr$pred)) / attr_se, 2)` standard errors). The
#' interpretation is that the deficit of `ssd_attr` in @fig-sizing-diversity is its smaller
#' panel, not a different process; the grid-point differences are noisy (the
#' per-point ratio of predicted to observed difference ranges from `r fmt(min(attr_pt), 1)` to
#' `r fmt(max(attr_pt), 1)` over the 20 sizes) and no test of the residual at a single size was made.
#' 
#' @fig-sizing-ancestry shows the same separation along the genome, on two live
#' panels (4 cM map, distortion active, one population each).
#' 
## -----------------------------------------------------------------------------
#| label: fig-sizing-ancestry
#| fig-cap: "Frequency of P1 ancestry at each marker, ordered along chromosomes 1 to 10 (grey verticals: chromosome boundaries), in one SSD F4 panel from $N$ = 20 F2 plants and one from $N$ = 300; a single population each, simulated live (4 cM map, distortion active, seeds 6 and 7), so no error band. Dashed: 0.5, the neutral expectation. At $N$ = 20 the whole curve is noisy: that is drift, and more plants reduce it. At $N$ = 300, in this one population, every marker with $\\lvert p - 0.5 \\rvert > 0.10$ lies on one of the three chromosomes that carry a distorter, the departure peaks within one marker of the distorter (dotted red lines) and falls off over tens of cM on both sides, and the largest departure on the other seven chromosomes is 0.07: the deterministic bias. Other seeds were not drawn."
#| fig-alt: "Line chart of P1 ancestry frequency (0 to 1) at each marker along chromosomes 1 to 10, for one panel from 20 F2 plants and one from 300. The N = 20 curve wanders widely around the dashed 0.5 line; the N = 300 curve stays within about 0.07 of 0.5 on seven chromosomes and departs on the three chromosomes that carry a distorter, with a peak at each dotted red line."
map4 <- build_map(maize_chr_len, spacing_cM = 4)
dist <- make_distortion(map4, f2_distorters)
n_small <- 20; n_large <- 300
stopifnot(n_small == 20, n_large == 300)  # N = 20 and N = 300 in caption and legend
set.seed(6)
small <- panel_freq(run_scheme("ssd", n_small, map4, dist, f2_opt))
set.seed(7)
large <- panel_freq(run_scheme("ssd", n_large, map4, dist, f2_opt))
# statements of the caption and the alt text, for this seed
dev_l  <- abs(large - 0.5)
free_c <- !(map4$chr %in% f2_distorters$chr)
idx_d  <- vapply(seq_len(nrow(f2_distorters)), function(i)
                   marker_index(map4, f2_distorters$chr[i], f2_distorters$pos_cM[i]),
                 integer(1))
stopifnot(all(map4$chr[dev_l > 0.10] %in% f2_distorters$chr),
          round(max(dev_l[free_c]), 2) == 0.07,
          all(vapply(seq_along(idx_d), function(i) {
            on <- which(map4$chr == f2_distorters$chr[i])
            abs(on[which.max(dev_l[on])] - idx_d[i]) <= 1 }, logical(1))))

plot(small, type = "l", col = book_pal[["mid"]], ylim = c(0, 1),
     xlab = "genome (chromosomes 1-10)", ylab = "P1 ancestry frequency", xaxt = "n")
lines(large, col = book_pal[["ink"]], lwd = 1.6)
abline(h = 0.5, lty = 2, col = "grey50")
# chromosome boundaries and distorter positions
bnd <- which(map4$first)
axis(1, at = (c(bnd, map4$m + 1)[-1] + bnd) / 2, labels = seq_along(map4$chr_len))
abline(v = bnd[-1] - 0.5, col = book_pal[["light"]])
for (i in seq_len(nrow(f2_distorters)))
  abline(v = marker_index(map4, f2_distorters$chr[i], f2_distorters$pos_cM[i]),
         col = book_pal[["loss"]], lty = 3)
legend("topleft", c("N = 20", "N = 300", "distorter"), col = book_pal[c("mid", "ink", "loss")],
       lty = c(1, 1, 3), lwd = c(1, 1.6, 1), bty = "n", cex = 0.8, horiz = TRUE)

#' 
#' ### The bulk retains the least diversity, and resampling alone accounts for part of it {#sec-sizing-bulk}
#' 
#' @tbl-sizing-bulk-vs-ssd sets the bulk against the lowest of the other four
#' schemes at ten of the grid sizes (the same ten as @tbl-sizing-ssd-grid), with the
#' between-replicate dispersion of both.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-bulk-vs-ssd
#| tbl-cap: "Diversity retained $D$ of the bulk ($\\beta$ = 6) against the lowest-$D$ of the other four schemes, at ten of the twenty grid sizes $N$ (cached grid, `regenerate.R f2size`, 2 cM map, distortion active). Means over $n_{rep}$ replicate populations with the between-replicate s.d. in parentheses; margin: (other - bulk) / s.e., with s.e. = $\\sqrt{s_b^2/n_{rep} + s_o^2/n_{rep}}$."
#| echo: false
bk <- do.call(rbind, lapply(sort(unique(f2$N)), function(N) {
  d <- f2[f2$N == N, ]
  b <- d[d$scheme == "bulk", ]
  o <- d[d$scheme != "bulk", ]
  o <- o[which.min(o$div), ]
  data.frame(N = N, n_rep = b$n_rep, D_bulk = b$div, sd_bulk = b$div_sd,
             lowest_other = o$scheme, D_other = o$div, sd_other = o$div_sd,
             margin = (o$div - b$div) / sqrt(b$div_sd^2 / b$n_rep +
                                              o$div_sd^2 / o$n_rep))
}))
bulk_lowest_all <- all(bk$margin > 0)
stopifnot(bulk_lowest_all)   # "lowest at 20 of 20" in the text
show <- bk[bk$N %in% c(10, 30, 50, 70, 90, 110, 150, 190, 290, 390), ]
knitr::kable(data.frame(
  N = show$N, n_rep = show$n_rep,
  `D bulk (s.d.)` = paste0(fmt(show$D_bulk, 3), " (", fmt(show$sd_bulk, 4), ")"),
  `lowest other` = show$lowest_other,
  `D other (s.d.)` = paste0(fmt(show$D_other, 3), " (", fmt(show$sd_other, 4), ")"),
  margin = fmt(show$margin, 1), check.names = FALSE))

#' 
#' The bulk has the lowest mean $D$ of the five schemes at
#' `r sum(bk$margin > 0)` of the `r nrow(bk)` grid values of $N$, with a margin to
#' the next-lowest scheme of `r fmt(min(bk$margin), 1)` to
#' `r fmt(max(bk$margin), 1)` standard errors. (The comparator is the minimum of
#' four means, which makes the margin conservative.) That is a statement about the
#' scheme as built, which has two ingredients: `bulk_weights()` raises the seed
#' contribution of plants with more P1 ancestry, with $\beta$ =
#' `r f2_opt$beta_bulk`, so the loss of P2 ancestry is built in, and the parents of
#' each generation are sampled **with replacement** (`sample.int(..., replace = TRUE)`
#' in `run_scheme()`), which is resampling drift with no selection. The margins do not separate
#' the two. A bulk panel is also not $N$ independent lines: its lines descend from
#' resampled parents, so the $N$ of this curve is not the $N$ of
#' @eq-sizing-div, which needs independent lines.
#' 
#' The control is the same scheme with $\beta$ = 0: sampling with replacement, equal
#' weights, no selection. It is computed live (@tbl-sizing-bulk-control).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-bulk-control
#| tbl-cap: "Control for the bulk: diversity retained $D$ with $\\beta$ = 0 (parents sampled with replacement at equal weights; 2 cM map, distortion active), against the cached SSD and bulk ($\\beta$ = 6) rows. Pops: live populations per $N$ (seed 900000 + 100 $N$ + population index, one `set.seed()` before each population). D bulk0 and SE bulk0: mean and standard error between those populations. Lowest cached other: the lowest mean $D$ among the four cached non-bulk schemes at that $N$; z below other: (Lowest cached other - D bulk0) / sqrt(SE bulk0^2 + s.e.^2 of that cached mean), normal approximation; Below others: z below other > 2. Resampling share: (D SSD - D bulk0) / (D SSD - D bulk6), the fraction of the bulk deficit against SSD that is present without selection; Selection share: 1 - Resampling share. The shares are ratios of means and carry the standard errors of D bulk0, D SSD and D bulk6."
#| tbl-colwidths: [4, 7, 7, 8, 8, 8, 10, 11, 14, 12, 11]
N_bc   <- c(10, 30, 110, 390)
n_ctrl <- c(40, 40, 30, 20)
stopifnot(all(N_bc %in% f2$N), identical(N_bc, c(10, 30, 110, 390)),
          identical(n_ctrl, c(40, 40, 30, 20)))   # sizes and counts in the text
map_bc  <- build_map(maize_chr_len, spacing_cM = 2)
dist_bc <- make_distortion(map_bc, f2_distorters, active = TRUE)
opt_b0  <- within(f2_opt, beta_bulk <- 0)
bc <- do.call(rbind, lapply(seq_along(N_bc), function(i) {
  N <- N_bc[i]
  D <- vapply(seq_len(n_ctrl[i]), function(j) {
    set.seed(900000 + 100 * N + j)
    diversity_retained(panel_freq(run_scheme("bulk", N, map_bc, dist_bc, opt_b0)))
  }, numeric(1))
  g <- function(sch) f2[f2$scheme == sch & f2$N == N, ]
  d_ssd <- g("ssd")$div; d_b6 <- g("bulk")$div
  other <- f2[f2$N == N & f2$scheme != "bulk", ]
  o1 <- other[which.min(other$div), ]
  data.frame(N = N, n_ctrl = n_ctrl[i], D_ssd = d_ssd, D_bulk0 = mean(D),
             se_bulk0 = stats::sd(D) / sqrt(n_ctrl[i]), D_bulk6 = d_b6,
             lowest_cached_other = o1$div, z_below_other =
               (o1$div - mean(D)) / sqrt((stats::sd(D)^2 / n_ctrl[i]) +
                                         o1$div_sd^2 / o1$n_rep),
             resampling_share = (d_ssd - mean(D)) / (d_ssd - d_b6))
}))
bc$selection_share <- 1 - bc$resampling_share
bc$below_others <- bc$z_below_other > 2
# thinnest size among those with z > 2: scheme and cached replicates of the comparator
thin_N <- bc$N[bc$below_others][which.min(bc$z_below_other[bc$below_others])]
thin_o <- f2[f2$N == thin_N & f2$scheme != "bulk", ]
thin_o <- thin_o[which.min(thin_o$div), ]
thin_z <- bc$z_below_other[bc$N == thin_N]
knitr::kable(fmt(bc, 4), col.names = c(
  "N", "Pops", "D SSD", "D bulk0", "SE bulk0", "D bulk6", "Lowest cached other",
  "z below other", "Resampling share", "Selection share", "Below others"))

#' 
#' At $N$ = `r paste(N_bc, collapse = ", ")` the bulk with $\beta$ = 0 retains
#' $D$ = `r paste(fmt(bc$D_bulk0, 3), collapse = ", ")`, against SSD
#' `r paste(fmt(bc$D_ssd, 3), collapse = ", ")` and the bulk with $\beta$ = 6
#' `r paste(fmt(bc$D_bulk6, 3), collapse = ", ")`. Resampling alone therefore
#' accounts for `r paste(fmt(100 * bc$resampling_share, 0), collapse = "%, ")`% of the
#' deficit of the bulk against SSD at those four sizes, and the weights for the rest;
#' at $N$ = `r paste(N_bc[bc$below_others], collapse = ", ")` the bulk with $\beta$ = 0 is more than two
#' standard errors below the lowest cached scheme of the other four (z =
#' `r paste(fmt(bc$z_below_other[bc$below_others], 1), collapse = ", ")`; the difference of the two means over the square
#' root of the sum of their squared standard errors, normal approximation), and at
#' $N$ = `r paste(N_bc[!bc$below_others], collapse = ", ")` it is not
#' (z = `r paste(fmt(bc$z_below_other[!bc$below_others], 1), collapse = ", ")`). At the sizes where it is, the ordering of the
#' bulk below the other four does not need selection; the thinnest margin is at $N$ = `r thin_N` (z = `r fmt(thin_z, 1)`), where the
#' comparator is `r thin_o$scheme` with `r thin_o$n_rep` cached replicates and the control
#' is one set of `r bc$n_ctrl[bc$N == thin_N]` populations. The comparator is the lowest of four means, which
#' makes z conservative for the direction of the claim. The inference is that the share of the bulk's deficit that needs no
#' selection falls with $N$, from `r fmt(100 * bc$resampling_share[1], 0)`% at $N$ = `r N_bc[1]` to
#' `r fmt(100 * bc$resampling_share[4], 0)`% at $N$ = `r N_bc[4]`, and that the part due to the
#' weights depends on $\beta$, which was not varied. The controls are four sizes of 20 to 40
#' populations each, not the 20 sizes of the grid. If P2 is the
#' donor whose germplasm the cross was made to introduce, and natural selection in
#' the bulk favours P1 ancestry as this model assumes, the bulk is not a cheaper SSD:
#' it is a different experiment.
#' 
#' ### Block length changes little with N in the grid
#' 
#' @tbl-sizing-block-length summarises block length and the junction-on-$N$
#' slope per scheme.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-block-length
#| tbl-cap: "Mean block length (cM) and the least-squares slope of junctions per haplotype on $N$, per scheme, from the cached grid's junction counts (`regenerate.R f2size`, 2 cM map, distortion active, one replicate mean per grid $N$, $N$ = 10 to 390; ordinary least squares, the 20 means having 10 to 40 replicates each and the cache storing no per-replicate junction counts, so no weighted fit is possible). block_min_cM, block_max_cM: range over $N$ of total map length / (junctions + chromosomes); junc_slope_per_100 and slope_se_per_100: slope and its standard error, junctions per 100 plants."
nchr <- length(map$chr_len)
blk <- do.call(rbind, lapply(unique(f2$scheme), function(s) {
  d <- f2[f2$scheme == s, ]
  b <- map$total_cM / (d$junc + nchr)    # mean block length, cM
  fit <- summary(stats::lm(d$junc ~ d$N))$coefficients
  data.frame(scheme = s, block_min_cM = min(b), block_max_cM = max(b),
             junc_slope_per_100 = 100 * fit[2, 1],
             slope_se_per_100 = 100 * fit[2, 2])
}))
knitr::kable(fmt(blk, 2))

#' 
#' Mean block length is computed from the cached junction counts as total map
#' length over (junctions + chromosomes), the definition of
#' `expected_junctions()`. Under SSD it ranges from
#' `r fmt(blk$block_min_cM[blk$scheme == "ssd"], 1)` to
#' `r fmt(blk$block_max_cM[blk$scheme == "ssd"], 1)` cM across $N$ =
#' `r min(f2$N)` to `r max(f2$N)`, and the slope of junctions on $N$ is
#' `r fmt(blk$junc_slope_per_100[blk$scheme == "ssd"], 3)` junctions per 100 plants
#' (s.e. `r fmt(blk$slope_se_per_100[blk$scheme == "ssd"], 3)`). One and two
#' intercrossing cycles shorten the blocks to about
#' `r fmt(mean(c(blk$block_min_cM[blk$scheme == "syn1"], blk$block_max_cM[blk$scheme == "syn1"])), 1)`
#' and
#' `r fmt(mean(c(blk$block_min_cM[blk$scheme == "syn2"], blk$block_max_cM[blk$scheme == "syn2"])), 1)`
#' cM. The counts carry the junction deficit measured in @sec-sizing-verify, so
#' the absolute lengths are too long, by somewhat less than that deficit (a count of blocks is
#' junctions plus chromosomes, and only the junctions carry the deficit); the comparison across $N$ and
#' across schemes is what @tbl-sizing-block-length supports.
#' 
## -----------------------------------------------------------------------------
#| include: false
blk$z <- blk$junc_slope_per_100 / blk$slope_se_per_100
junc_mean <- vapply(blk$scheme, function(s) mean(f2$junc[f2$scheme == s]), numeric(1))
blk$pct_range <- 100 * blk$junc_slope_per_100 * (max(f2$N) - min(f2$N)) / 100 / junc_mean
imax <- which.max(abs(blk$z))

#' 
#' The slope is not specific to SSD: over the five schemes the slopes are within
#' `r fmt(min(blk$z), 2)` to `r fmt(max(blk$z), 2)` standard errors of zero (the standard
#' errors are those of an unweighted fit, which treats the 20 means as equally precise
#' although they have 10 to 40 replicates), the
#' largest in absolute value being `r blk$scheme[imax]` at
#' `r fmt(blk$junc_slope_per_100[imax], 2)` junctions per 100 plants. Over the
#' `r max(f2$N) - min(f2$N)` plants of the grid it amounts to at most
#' `r fmt(max(abs(blk$pct_range)), 1)`% of that scheme's mean junction count. Within
#' this grid, the mean number of junctions per haplotype of unselected lines is
#' therefore set by the number of meioses and changes by about that much, at most,
#' with $N$. That flat slope could not have failed: nothing in these schemes selects on
#' junctions, so their expected count does not depend on $N$ (@tbl-sizing-expected-junctions).
#' It is also not a measure of linkage drag, which is the donor segment retained
#' around a selected target allele (@sec-backcross) and requires a target and
#' selection on it; the five schemes here select on none, and drag was not measured.
#' What the Syn rows of @tbl-sizing-expected-junctions quantify is the number of
#' crossovers an intercrossing cycle adds ($0.5L$), not any effect on drag.
#' 
#' An intercrossing cycle also has a cost in the chapter's own grid, which the
#' junction count does not show: Syn1 and Syn2 retain less diversity than SSD at the same $N$.
#' 
## -----------------------------------------------------------------------------
#| label: syn-cost
#| include: false
syn_cost <- do.call(rbind, lapply(c("syn1", "syn2"), function(sc) {
  a <- f2[f2$scheme == sc, ]; b <- f2[f2$scheme == "ssd", ]
  stopifnot(identical(a$N, b$N))
  d  <- a$div - b$div
  se <- sqrt(a$div_sd^2 / a$n_rep + b$div_sd^2 / b$n_rep)
  data.frame(scheme = sc, mean_diff = mean(d),
             n_below = sum(d < 0), n_beyond2se = sum(d < -2 * se), n_sizes = length(d),
             diff_N10 = d[a$N == 10])
}))
stopifnot(all(syn_cost$n_below == syn_cost$n_sizes),
          all(syn_cost$n_beyond2se == syn_cost$n_sizes))   # "at every size, beyond 2 s.e."
syn2_lowest <- sum(bk$lowest_other == "syn2")                # rows of the bulk comparator

#' 
#' At each of the `r syn_cost$n_sizes[1]` grid sizes the difference in $D$ from SSD is
#' negative and more than two standard errors from zero for both: the mean difference
#' over the grid is `r fmt(syn_cost$mean_diff[1], 4)` for Syn1 and
#' `r fmt(syn_cost$mean_diff[2], 4)` for Syn2, and at $N$ = 10 it is
#' `r fmt(syn_cost$diff_N10[1], 4)` and `r fmt(syn_cost$diff_N10[2], 4)`. Syn2 is the
#' lowest of the four non-bulk schemes at `r syn2_lowest` of the `r nrow(bk)` grid sizes
#' (computed on all of them; @tbl-sizing-bulk-vs-ssd prints ten). The recombination bought by an intercrossing cycle was
#' therefore paid for in diversity retained in this grid, by an amount of the
#' order of the distortion gap of SSD (`r fmt(min(gap), 4)` to `r fmt(max(gap), 4)`). Whether the recombination is worth that cost depends on a target
#' that this chapter does not simulate.
#' 
#' ### The plants needed depend on the objective {#sec-sizing-saturation}
#' 
#' The question "what is the optimal $N$?" has no single answer for this simulated
#' cross (@tbl-sizing-saturation). For diversity retained $D$ and for the worst
#' region $\min(p, 1-p)$ the grid supplies a curve and no natural size: the loss of $D$
#' follows $a + c/N$ (@sec-sizing-results), so the gain per added plant falls as $1/N^2$ and
#' never reaches zero. A size can be read off only by a criterion. A natural one is
#' relative: $N_{90}$, the smallest grid $N$ whose
#' replicate mean has reached 90% of the gain from the smallest to the largest $N$
#' tested. That number is fixed by the two ends of the grid, not by the curve, as
#' the same SSD means show when the grid is trimmed (@tbl-sizing-n90-ends).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-n90-ends
#| tbl-cap: "$N_{90}$ of the SSD means of the cached grid, for the grid trimmed at one end: smallest grid $N$ whose mean has reached 90% of the gain from the first to the last retained size. Columns 3 to 5 are $N_{90}$ of $D$ (diversity retained), of min(p, 1-p) (worst region; SA7 and @tbl-sizing-ssd-grid) and of the closed form $1 - (1 - H)/N$, $H$ = 0.125, on the same trimmed grid ends (continuous $N$). Lower end: first retained size, upper end 390; upper end: last retained size, lower end 10."
n90 <- function(N, y) {
  thr <- y[1] + 0.9 * (y[length(y)] - y[1])
  N[which(y >= thr)[1]]
}
n90_neutral <- function(lo, hi) {      # continuous N at which 1 - 0.875/N reaches 90%
  y <- function(N) 1 - 0.875 / N
  0.875 / (1 - (y(lo) + 0.9 * (y(hi) - y(lo))))
}
trim <- function(lo, hi) {
  k <- ssd$N >= lo & ssd$N <= hi
  c(D = n90(ssd$N[k], ssd$div[k]), pmin = n90(ssd$N[k], ssd$pmin[k]),
    neutral = n90_neutral(lo, hi))
}
ends_lo <- c(10, 30, 50, 70); ends_hi <- c(190, 290, 390)
tr_lo <- t(vapply(ends_lo, function(l) trim(l, max(ssd$N)), numeric(3)))
tr_hi <- t(vapply(ends_hi, function(u) trim(min(ssd$N), u), numeric(3)))
n90_tab <- data.frame(end = c(rep("lower", length(ends_lo)), rep("upper", length(ends_hi))),
                      N_end = c(ends_lo, ends_hi), rbind(tr_lo, tr_hi))
stopifnot(tr_lo[1, "D"] == n90(ssd$N, ssd$div),   # full grid = the earlier criterion
          all(diff(tr_lo[, "D"]) >= 0), tr_lo[3, "D"] > tr_lo[1, "D"])  # moves with the lower end
knitr::kable(fmt(n90_tab, 1), col.names = c("end trimmed", "retained end $N$", "$N_{90}$ of $D$",
                           "$N_{90}$ of min(p, 1-p)", "$N_{90}$ of closed form"))

#' 
#' With the grid as shipped, $N_{90}$ of $D$ is `r tr_lo[1, "D"]`; with the smallest
#' retained size at `r ends_lo[3]`, `r tr_lo[3, "D"]`. The same shift occurs in the
#' closed form, `r fmt(tr_lo[1, "neutral"], 0)` to `r fmt(tr_lo[3, "neutral"], 0)`, so it is a
#' property of a relative criterion on a curve of the form $1 - c/N$ and not of the
#' simulator. An ordering of diversity "before" recovery by $N_{90}$ would therefore be
#' produced by where the grid starts, and the chapter does not claim it. What the
#' grid does show is how an absolute criterion depends on $k$: recovery of a P2
#' homozygote at $k$ unlinked loci with probability $P \geq 0.95$. Its
#' distortion-free closed form, the classical formula for the number of plants needed
#' to recover a trait with a specified probability (cf. @sedcole1977, whose abstract
#' only was read), is
#' 
#' $$
#' N_{95}(k) = \frac{\log 0.05}{\log\left[1 - \left(\frac{1-H}{2}\right)^k\right]},
#' $$ {#eq-sizing-n95}
#' 
#' with $(1 - H)/2$ the probability that an F4 line is P2P2 at one locus (SA7), $k$
#' the number of loci, on different chromosomes, and $P(k, N) = 1 - [1 - ((1-H)/2)^k]^N$ the
#' probability that at least one of the $N$ F4 lines of a panel is P2P2 at all $k$ loci,
#' for loci drawn at random on distinct chromosomes (`multilocus_recovery()`, 300 locus
#' sets per population). @eq-sizing-n95 is the real solution of $P(k, N) = 0.95$; the
#' plants needed are its **ceiling**, the smallest integer $N$ with $P \geq 0.95$
#' (`r paste(fmt(n95_closed(k_ml), 2), collapse = ", ")` for $k$ =
#' `r paste(k_ml, collapse = ", ")`, so
#' `r paste(n95_int, collapse = ", ")` plants; the chunk `ml-replicates` asserts this against a
#' literal search, and `round()` would give a size at which $P < 0.95$). The closed form takes the lines as independent
#' and the loci as independent, which holds for $N$ F2 plants of one uniform F1 and
#' for loci on different chromosomes, and it takes a **fixed** per-locus probability
#' $(1-H)/2$; under distortion that probability differs between loci (SA5), and the
#' grid of @fig-sizing-multilocus averages $P$ over randomly drawn locus sets, so the closed form and the
#' grid are not the same estimand.
#' 
#' **Recovery is measured on replicate populations.** The cached grid holds
#' **one** population per $N$ for this objective, so its first-crossing $N$ cannot
#' be separated from between-population variance, and the first crossing of a noisy
#' curve is biased low. This section therefore replaces it by 20 live
#' populations per grid $N$ (SSD, 2 cM map, distortion active, the 20 sizes of the
#' grid, seed 20261108 + $N$), with the same 300 locus sets per population
#' (@fig-sizing-multilocus plots the replicate means). The
#' design was fixed before the run and not changed after its results were seen
#' (one earlier timing run used the same seeds and settings): $N_{95}$ is the first
#' grid $N$ whose replicate mean reaches 0.95, reported with a two-standard-error
#' bracket (last $N$ whose mean + 2 s.e. is below 0.95, first $N$ whose mean - 2 s.e.
#' is at or above it), and the standard error is between populations, so it includes
#' the locus-set sampling.
#' 
## -----------------------------------------------------------------------------
#| label: ml-replicates
#| include: false
n_ml <- 20
stopifnot(n_ml == 20)  # "20 live populations" in the text and in the figure caption
map2 <- build_map(maize_chr_len, spacing_cM = 2)
dist2 <- make_distortion(map2, f2_distorters, active = TRUE)
Ngrid <- sort(unique(ml$N))
kk <- sort(unique(ml$k))
mlr <- do.call(rbind, lapply(Ngrid, function(N) {
  set.seed(20261108 + N)
  P <- t(replicate(n_ml, {
    pop <- run_scheme("ssd", N, map2, dist2, f2_opt)
    vapply(kk, function(k) multilocus_recovery(pop, map2, k), numeric(1))
  }))
  data.frame(N = N, k = kk, P = colMeans(P),
             se = apply(P, 2, stats::sd) / sqrt(n_ml))
}))
# oracle of @eq-sizing-n95: smallest integer N with P >= 0.95, by explicit search
n95_search <- vapply(kk, function(k) {
  N <- 1; while (P_closed_f(k, N) < 0.95) N <- N + 1
  N
}, numeric(1))
stopifnot(identical(n95_search, ceiling(n95_closed(kk))), identical(n95_search, n95_int),
          all(P_closed_f(kk, round(n95_closed(kk))) < 0.95))   # round() would fall short
mlr_first <- vapply(kk, function(k) {
  d <- mlr[mlr$k == k, ]
  if (any(d$P >= 0.95)) d$N[which(d$P >= 0.95)[1]] else NA_real_
}, numeric(1))
mlr_br <- t(vapply(kk, function(k) {
  d <- mlr[mlr$k == k, ]
  lo <- d$N[d$P + 2 * d$se < 0.95]
  hi <- d$N[d$P - 2 * d$se >= 0.95]
  c(lo = if (length(lo)) max(lo) else NA_real_,
    hi = if (length(hi)) min(hi) else NA_real_)
}, numeric(2)))
ml_first95 <- vapply(kk, function(k) {   # cached one-population grid
  d <- ml[ml$k == k, ]; d <- d[order(d$N), ]
  if (any(d$P >= 0.95)) d$N[which(d$P >= 0.95)[1]] else NA_real_
}, numeric(1))
mlr_end <- mlr[mlr$N == max(mlr$N), ]
mlr$closed <- P_closed_f(mlr$k, mlr$N)
mlr$below2 <- mlr$P + 2 * mlr$se < mlr$closed

#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-saturation
#| tbl-cap: "Plants needed for four objectives (SSD, 2 cM map, distortion active). Rows D and min(p, 1-p): $N_{90}$ for a grid starting at 10, 30, 50 and 70 F2 plants and ending at 390 (@tbl-sizing-n90-ends), a property of the grid ends and not a size. Row SE($\\hat p$): no criterion, so no size. Recovery rows: 20 live populations per grid $N$, computed in this chapter and not cached; the columns are defined in @sec-sizing-saturation."
#| tbl-colwidths: [17, 16, 25, 11, 13, 18]
n95_grid_k3 <- min(Ngrid[P_closed_f(3, Ngrid) >= 0.95])
br_txt <- function(i) {
  b <- mlr_br[i, ]
  if (all(is.na(b))) "--"
  else if (is.na(b[["hi"]])) paste0("> ", max(mlr$N))
  else paste(ifelse(is.na(b[["lo"]]), "< 10", b[["lo"]]), "to", b[["hi"]])
}

# closed form against a neutral simulation, k = 5, N = N_chk (10 cM map), and the
# same design with the three distorters active (seed 9, declared before the run)
k_chk <- 5; N_chk <- 110
set.seed(8)
P_pops <- replicate(20, multilocus_recovery(
  run_scheme("ssd", N_chk, map10, neutral, f2_opt), map10, k_chk))
P_neutral <- mean(P_pops)
P_se      <- stats::sd(P_pops) / sqrt(length(P_pops))
P_closed  <- P_closed_f(k_chk, N_chk)
stopifnot(abs(P_neutral - P_closed) < 4 * P_se)  # 4 s.e. between populations
dist10 <- make_distortion(map10, f2_distorters, active = TRUE)
set.seed(9)
P_dpops <- replicate(20, multilocus_recovery(
  run_scheme("ssd", N_chk, map10, dist10, f2_opt), map10, k_chk))
P_dist    <- mean(P_dpops)
P_dist_se <- stats::sd(P_dpops) / sqrt(length(P_dpops))

fmt_ms <- function(m, se, d = 3) paste0(fmt(m, d), " (", fmt(se, d), ")")
stopifnot(all(is.na(mlr_first[kk >= 8])))   # "no grid N reaches the target" for k >= 8
n90_txt <- function(col) paste0(tr_lo[, col], " (start ", ends_lo, ")", collapse = ", ")
sat <- data.frame(
  Objective = c("Diversity retained (D)",
                "Worst region of the genome, min(p, 1-p)",
                "Precision of the panel's p_hat",
                paste0("Recovery of ", kk, " loci")),
  Criterion = c("N90, relative to the grid ends", "N90, relative to the grid ends",
                "none: SE falls as N^(-1/2)", rep("mean P >= 0.95", length(kk))),
  `Grid N reaching it` = c(n90_txt("D"), n90_txt("pmin"), "--",
                           ifelse(is.na(mlr_first), "not reached", mlr_first)),
  Bracket = c("--", "--", "--",
                       vapply(seq_along(kk), br_txt, character(1))),
  Value = c(fmt(ssd$div[ssd$N == Nmax], 4),
                           fmt(ssd$pmin[ssd$N == Nmax], 3),
                           fmt(ssd$se_p[ssd$N == Nmax], 4),
                           fmt_ms(mlr_end$P, mlr_end$se)),
  `Closed form N95, no distortion` = c("--", "--", "--", n95_int),
  check.names = FALSE)
knitr::kable(sat, col.names = c("Objective", "Criterion", "Grid N reaching it",
                                "Bracket (2 s.e.)", paste0("Value at N = ", Nmax),
                                "Closed form N95, no distortion"))

#' 
#' The columns of @tbl-sizing-saturation are as follows. "Grid N reaching it" for
#' the recovery rows is the first grid $N$ whose replicate mean $P$ is at least 0.95
#' (seeds 20261108 + $N$, as in @fig-sizing-multilocus); for $D$ and $\min(p, 1-p)$ it is $N_{90}$
#' of the cached SSD replicate means, one value per grid start. "Bracket (2 s.e.)" is
#' the last $N$ whose mean + 2 s.e. is below 0.95 and the first whose mean - 2 s.e. is
#' at or above it. "Value at $N$ = `r Nmax`" is, for the recovery rows, the mean (s.e.)
#' over the 20 populations at $N$ = `r max(mlr$N)`, and for the other rows the cached
#' SSD value at that $N$. "Closed form N95" is @eq-sizing-n95 rounded up to the next
#' integer, the smallest $N$ with $P \geq 0.95$ without distortion.
#' 
#' The closed form @eq-sizing-n95 was checked against a neutral simulation at $k$ = `r k_chk`, $N$ = `r N_chk` on a 10 cM map:
#' `r fmt(P_neutral, 3)` (s.e. `r fmt(P_se, 3)` between the 20 populations)
#' against `r fmt(P_closed, 3)`; the chunk asserts agreement within four such
#' standard errors. The same design with the three distorters active
#' (`set.seed(9)`, 20 populations) gives `r fmt(P_dist, 3)` (s.e.
#' `r fmt(P_dist_se, 3)`), `r fmt((P_closed - P_dist) / P_dist_se, 1)` standard
#' errors below the closed form. On the 2 cM grid, the replicate mean of $P$ lies
#' more than two standard errors below the closed form at
#' `r sum(mlr$below2[mlr$k >= 5])` of `r sum(mlr$k >= 5)` (grid $N$, $k$) points with
#' $k \geq 5$ (the points of one curve share their locus-set sampling and are not
#' independent). For $k = 3$, at
#' $N$ = `r min(mlr$N)` the replicate mean is `r fmt(mlr$P[mlr$k == 3 & mlr$N == min(mlr$N)], 3)`
#' and the closed form `r fmt(P_closed_f(3, min(mlr$N)), 3)`; the replicate curve first reaches 0.95 at grid $N$ = `r mlr_first[kk == 3]`, the closed form at
#' grid $N$ = `r n95_grid_k3`.
#' 
#' The inference is that distortion against P2, which all three distorters exert,
#' lowers the per-locus probability of a P2P2 line, so that the closed-form
#' $N_{95}$ understates what this simulated cross needs: at $k$ = 5 the closed form
#' gives `r n95_int[kk == 5]` plants and the replicated grid first reaches 0.95
#' at `r mlr_first[kk == 5]` (bracket `r br_txt(2)`). Both rest on one distorter
#' configuration (SA5) and on loci drawn at random on distinct chromosomes, whatever
#' their distance from a distorter. The grid value is a mean over locus sets: a mean
#' $P$ of 0.95 is not a probability of 0.95 for every set, sets with a locus in a
#' distorted region would be expected to need more plants, and the distribution of the plants needed over
#' locus sets was not measured, so the sizes of @tbl-sizing-saturation are for a
#' locus set drawn at random and not for a given one. The $N$ at which $k$ = 5 first
#' reaches 0.95, `r mlr_first[kk == 5]`, is also the $N_{90}$ of $D$ when the grid
#' starts at `r ends_lo[3]` (@tbl-sizing-n90-ends): the recovery numbers are
#' the ones this grid supports, the ordering of $D$ against them is not. For $k \geq 8$ the closed form already lies far
#' outside the grid, and no grid $N$ reaches the target: the replicate means at
#' $N$ = `r max(mlr$N)` are `r fmt(mlr_end$P[kk == 8], 3)` (s.e. `r fmt(mlr_end$se[kk == 8], 3)`) at $k$ = 8 and
#' `r fmt(mlr_end$P[kk == 10], 3)` (s.e. `r fmt(mlr_end$se[kk == 10], 3)`) at $k$ = 10. The cached one-population grid
#' (`f2_multilocus.csv`) first crosses 0.95 at `r ml_first95[kk == 3]` for $k$ = 3 and
#' at `r ml_first95[kk == 5]` for $k$ = 5; it is not used for any number of the
#' working table.
#' 
## -----------------------------------------------------------------------------
#| label: fig-sizing-multilocus
#| fig-cap: "Multilocus recovery: probability that at least one F4 line is homozygous for P2 at $k$ unlinked loci ($k$ = 3, 5, 8, 10), against the number of F2 plants $N$; SSD, distortion active, 2 cM map. Each point is the mean over 20 live populations per $N$ (seeds 20261108 + $N$, computed in this chapter), each with 300 random locus sets; bars are $\\pm$ 2 standard errors between the populations. Dashed: the distortion-free closed form of @eq-sizing-n95."
#| fig-alt: "Line chart of the probability of recovering a P2 homozygote at k loci against number of F2 plants from 10 to 390, replicate means with error bars, one line for each of k = 3, 5, 8 and 10, and dashed distortion-free curves above them; k = 3 rises from about 0.5 to 1, k = 5 from about 0.1 to about 0.99, k = 8 reaches about 0.3 and k = 10 about 0.06 at 390 plants."
stopifnot(isTRUE(all.equal(kk, c(3, 5, 8, 10))))  # k values hard-coded in the caption
# values in the alt text are "about": a band of 0.05, not a rounded digit, because
# the means are live draws (their s.e. is of the order of 0.01)
stopifnot(abs(mlr$P[mlr$k == 3 & mlr$N == 10] - 0.5) < 0.05,
          mlr_end$P[kk == 5] > 0.95, abs(mlr_end$P[kk == 8] - 0.3) < 0.05,
          abs(mlr_end$P[kk == 10] - 0.06) < 0.05)
# k colours: neutral grey ramp, distinct from the pool A/B colours of book_pal
cols_k <- grey(seq(0, 0.6, length.out = length(kk)))
plot(NA, xlim = range(mlr$N), ylim = c(0, 1), xlab = expression(N[F2]~"plants"),
     ylab = "P(at least one line P2P2 at all k loci)")
grid()
for (i in seq_along(kk)) {
  d <- mlr[mlr$k == kk[i], ]
  lines(d$N, d$P, type = "b", pch = 14 + i, cex = 0.6, col = cols_k[i], lwd = 1.8)
  w <- d$se > 0   # no bar where the 20 populations agree exactly
  arrows(d$N[w], d$P[w] - 2 * d$se[w], d$N[w], pmin(1, d$P[w] + 2 * d$se[w]),
         angle = 90, code = 3, length = 0.02, col = cols_k[i])
  lines(d$N, d$closed, lty = 2, col = cols_k[i])
}
# empty band between the k = 5 closed form (above 0.9) and the k = 8 closed form (below 0.45)
legend(x = max(mlr$N), y = 0.85, xjust = 1, yjust = 1, paste("k =", kk), col = cols_k,
       lwd = 1.8, pch = 14 + seq_along(kk), bty = "n")

#' 
#' The marginal gain in $D$ is the other side of the same curve. The standard
#' error of each step combines the two replicate means (@tbl-sizing-steps):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-steps
#| tbl-cap: "Gain in mean $D$ between consecutive grid sizes, SSD, cached grid (`regenerate.R f2size`, 2 cM map, distortion active). s.e.: standard error of the difference of the two replicate means, $\\sqrt{s_1^2/n_1 + s_2^2/n_2}$ with $s$ the between-replicate s.d. of $D$ and $n$ the replicate count at each size; neutral: the gain $(1 - H)(1/N_1 - 1/N_2)$ expected without distortion; z: gain / s.e."
#| echo: false
steps <- data.frame(
  step = paste0(utils::head(ssd$N, -1), " -> ", ssd$N[-1]),
  gain_in_D = diff(ssd$div),
  se = sqrt(utils::head(ssd$div_sd^2 / ssd$n_rep, -1) +
            ssd$div_sd[-1]^2 / ssd$n_rep[-1]),
  neutral = 0.875 * (1 / utils::head(ssd$N, -1) - 1 / ssd$N[-1]))
steps$z <- steps$gain_in_D / steps$se
N_from <- 90   # steps from here on: the neutral loss 0.875 / N is below 1%
stopifnot(0.875 / N_from < 0.01, 0.875 / ssd$N[which(ssd$N == N_from) - 1] > 0.01)
past <- steps[ssd$N[-nrow(ssd)] >= N_from, ]
knitr::kable(fmt(steps, 4), col.names = c("step", "gain_in_D", "s.e.", "neutral", "z"))

#' 
#' From $N$ = `r N_from`, where the neutral loss $(1 - H)/N$ falls below 1%, the
#' `r nrow(past)` steps of 20 plants gain between `r fmt(min(past$gain_in_D), 4)` and
#' `r fmt(max(past$gain_in_D), 4)`; `r sum(abs(past$z) < 2)` of them are within two
#' standard errors of zero and the step `r past$step[which.max(past$z)]` is
#' `r fmt(max(past$z), 1)` standard errors above it. The neutral gain per step falls from
#' `r fmt(past$neutral[1], 5)` to `r fmt(past$neutral[nrow(past)], 5)` over those steps, against
#' standard errors of `r fmt(min(past$se), 5)` to `r fmt(max(past$se), 5)`, so the table
#' shows where the grid stops resolving a single step, not where the gain stops. The
#' cumulative gain to $N$ = `r Nmax` is resolved.
#' 
#' ## Sizing the F1 {#sec-sizing-f1}
#' 
#' With fully homozygous parents the F1 is genetically uniform and the decision is
#' logistical.
#' 
## -----------------------------------------------------------------------------
#| include: false
h_res <- 0.05   # fraction of loci still heterozygous in each parent (scenario)
n_loc <- 5000   # independent loci polymorphic between the parents (scenario)

#' 
#' Suppose instead that each parent is still heterozygous at a
#' fraction $h_{res}$ of the $n_{loc}$ loci that are polymorphic between the two
#' parents and segregate independently. Here $1 - h_{res}$ is the proportion of
#' those loci at which a parent is homozygous, not an inbreeding coefficient
#' relative to a base population, and $h_{res}$ = `r h_res`,
#' $n_{loc}$ = `r n_loc` are scenario values, not estimates for any
#' germplasm. Heterozygosity is assumed to arise independently in the two
#' parents, so there are $2 h_{res} n_{loc}$ heterozygous (parent, locus) pairs in
#' expectation. Each F1 plant receives one random gamete from each parent, so at a
#' heterozygous (parent, locus) pair one of the parent's two alleles is
#' transmitted to no F1 plant when all $n$ plants receive the same one, with
#' probability $2(1/2)^n$. The expected number of **parental alleles lost** is
#' therefore $2 h_{res} n_{loc} \cdot 2(1/2)^n$, the quantity `f1_sizing()`
#' returns.
#' 
#' That is not the number of loci lost. Under the biallelic assumption of SA1, a
#' parent heterozygous $Aa$ at a locus where the other parent is $aa$ loses
#' polymorphism at that locus only if every F1 plant receives $a$, with
#' probability $(1/2)^n$; losing $a$ leaves the other parent's $a$ in the F2. A
#' locus heterozygous in both parents (probability $h_{res}^2$) becomes
#' monomorphic only if all $n$ F1 plants are $AA$ or all are $aa$, with
#' probability $2(1/4)^n$. The expected number of **loci made monomorphic** is
#' $n_{loc}\left[2 h_{res}(1 - h_{res})(1/2)^n + h_{res}^2 \cdot 2(1/4)^n\right]$
#' (@tbl-sizing-f1).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-f1
#| tbl-cap: "Against the number $n$ of F1 plants, at the scenario values $h_{res}$ = 0.05 and $n_{loc}$ = 5000 independent loci: p_loss_per_locus, $2(1/2)^n$, the probability that a heterozygous (parent, locus) pair loses one of its two alleles (every F1 plant receives the same one); alleles_lost, the expected number of parental alleles lost (`f1_sizing()`; heterozygous (parent, locus) pairs at which one allele reaches no F1 plant); P_none_lost, the probability that no parental allele is lost; loci_monomorphic, the expected number of loci made monomorphic (biallelic loci, computed in the chunk); P_none_mono, the probability that no locus is made monomorphic. The probabilities treat the $2 n_{loc}$ (parent, locus) pairs, or the $n_{loc}$ loci, as independent. Rows shown at selected $n$, including the thresholds and the sizes below them; values to three significant digits. The monomorphic count is checked in the chunk against an enumeration of the parental genotype classes (`p_mono()`)."
s <- f1_sizing(n_F1 = 1:20, h_res = h_res, n_loci_eff = n_loc)
lost_col <- grep("lost", names(s), value = TRUE)   # alleles lost, per f1_sizing()
lost_col <- setdiff(lost_col, "p_loss_per_locus")
stopifnot(length(lost_col) == 1,
          isTRUE(all.equal(s[[lost_col]], 2 * h_res * n_loc * 2 * 0.5^s$n_F1)))
names(s)[names(s) == lost_col] <- "alleles_lost"   # the column counts alleles, not loci
lost_col <- "alleles_lost"
# probability that no (parent, locus) pair loses an allele: each of the 2 n_loc pairs is
# heterozygous (h_res) and loses one allele (2 (1/2)^n), independently
s$P_none_lost <- (1 - h_res * s$p_loss_per_locus)^(2 * n_loc)
q_mono <- 2 * h_res * (1 - h_res) * 0.5^s$n_F1 + h_res^2 * 2 * 0.25^s$n_F1
s$loci_monomorphic <- n_loc * q_mono
s$P_none_mono      <- (1 - q_mono)^n_loc
# oracle: enumeration of parental genotype classes. A gamete is allele 0 or 1;
# a heterozygous parent transmits (1/2, 1/2), a homozygous one allele 0, except
# in the homozygous x homozygous case, where the parents differ (SA1). The F2 is
# monomorphic iff all n F1 plants have the same dose and it is 0 or 2.
p_mono <- function(g1, g2, n) {
  d <- c(g1[1] * g2[1], g1[1] * g2[2] + g1[2] * g2[1], g1[2] * g2[2])
  d[1]^n + d[3]^n
}
het <- c(0.5, 0.5); hom0 <- c(1, 0); hom1 <- c(0, 1)
enum_mono <- n_loc * (h_res^2 * p_mono(het, het, s$n_F1) +
                      2 * h_res * (1 - h_res) * p_mono(het, hom0, s$n_F1) +
                      (1 - h_res)^2 * p_mono(hom0, hom1, s$n_F1))
stopifnot(isTRUE(all.equal(s$loci_monomorphic, enum_mono)))
n_f1     <- min(s$n_F1[s[[lost_col]] < 1])
n_f1_loc <- min(s$n_F1[s$loci_monomorphic < 1])
n_f1_95  <- min(s$n_F1[s$P_none_lost >= 0.95])        # no allele lost, probability >= 0.95
n_f1_95m <- min(s$n_F1[s$P_none_mono >= 0.95])
s_show <- s[s$n_F1 %in% sort(unique(c(4, n_f1_loc - 1, n_f1_loc, n_f1, n_f1_95m,
                                      n_f1_95, 20))), ]
s_show[-1] <- lapply(s_show[-1], formatC, digits = 3, format = "g")
knitr::kable(s_show, row.names = FALSE)

#' 
#' `r n_f1` F1 plants is the smallest number that puts the expected number
#' of parental alleles lost below one (`r fmt(s[[lost_col]][n_f1], 3)`, against
#' `r fmt(s[[lost_col]][n_f1 - 1], 3)` with `r n_f1 - 1` plants).
#' `r n_f1_loc` plants is the smallest number that puts the expected number of
#' loci made monomorphic below one
#' (`r fmt(s$loci_monomorphic[n_f1_loc], 3)`, against
#' `r fmt(s$loci_monomorphic[n_f1_loc - 1], 3)` with `r n_f1_loc - 1`
#' plants). The first criterion is the stricter: it also counts an allele lost
#' from one parent that the other parent still carries. An expectation below one is
#' not a guarantee, and at those sizes the probability of at least one loss is
#' large: with `r n_f1` plants the probability that no parental allele is lost is
#' `r fmt(s$P_none_lost[n_f1], 3)`, so at least one is lost with probability
#' `r fmt(1 - s$P_none_lost[n_f1], 3)`; with `r n_f1_loc` plants the probability that no locus is made
#' monomorphic is `r fmt(s$P_none_mono[n_f1_loc], 3)`. For a probability of at least 0.95 of no allele lost
#' the smallest number is `r n_f1_95`, and of no locus made monomorphic `r n_f1_95m`. These are the F1
#' sizes under the stated assumptions, independent loci and independent
#' heterozygosity in the two parents included, and under the criterion chosen:
#' "expectation below one" is a convention of this section, not an optimum.
#' 
#' ## Working numbers {#sec-sizing-working}
#' 
#' @tbl-sizing-working-numbers collects the sizing decisions generation by
#' generation.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-working-numbers
#| tbl-cap: "Working numbers for this simulated cross, read off the SSD rows of the cached grid ($N$ = 10 to 390 F2 plants, 2 cM map, distortion active, one distorter configuration) and `f1_sizing()` at the scenario values $h_{res}$ = 0.05, $n_{loc}$ = 5000. Size for the objective that binds: $D$ has no size here, only the law $1 - D = a + c/N$ and a floor $a$ that more plants did not reduce in the grid. The F2 numbers are plants of SSD without attrition; with the attrition of SA6 the F4 panel holds fewer lines than $N$. The recovery numbers are replicate means over 20 live populations per $N$ (@tbl-sizing-saturation), with their 2-s.e. brackets; no number is read from a single population."
#| tbl-colwidths: [15, 29, 56]
#| echo: false
stopifnot(h_res == 0.05, n_loc == 5000)  # values hard-coded in the caption
F_F3 <- 1 - 0.25                     # F^(2) = 1 - (1/2)^2: inbreeding of an F3 plant, F1 as base
P_k  <- setNames(mlr_end$P, kk)
k_hit <- max(kk[!is.na(mlr_first)])  # largest k reaching mean P >= 0.95 on the grid
knitr::kable(data.frame(
  Generation = c("F1", "F2", "", "", "F3", "F4"),
  `Size needed` = c(paste0(n_f1, " F1 plants (expected parental alleles lost below 1)"),
             paste0(mlr_first[kk == k_hit], " F2 plants if the binding objective is recovery at k = ",
                    k_hit, " (bracket ", br_txt(which(kk == k_hit)), ")"),
             paste0("not reached at N <= ", Nmax,
                    " for recovery at k >= 8; for p_hat, N = 0.25 (1 - H) / s^2 for a stated target s.e. s"),
             "no size for D: a law, not a criterion",
             "same N (SSD, one seed per plant)",
             "lines x plants per line set by seed need"),
  Rationale = c(
    paste0("One genotype in the F1 with homozygous parents, a logistical call. With h_res = ",
           h_res, " in both parents, ", n_f1,
           " plants put expected parental alleles lost below 1 (",
           n_f1_loc, " put expected loci made monomorphic below 1; the probability that no allele is lost is then ",
           fmt(s$P_none_lost[n_f1], 3), ", and reaches 0.95 at ", n_f1_95, " plants)"),
    paste0("First grid N with mean P(recovery) >= 0.95 at k = ", k_hit,
           ", 20 populations per N; closed form without distortion: ",
           n95_int[kk == k_hit], ". With the attrition of SA6 the F4 panel keeps ",
           fmt(100 * min(f2$n_final[f2$scheme == "ssd_attr"] / f2$N[f2$scheme == "ssd_attr"]), 0),
           "% to ",
           fmt(100 * max(f2$n_final[f2$scheme == "ssd_attr"] / f2$N[f2$scheme == "ssd_attr"]), 0),
           "% of N lines"),
    paste0("At N = ", Nmax, ", mean P(recovery) = ",
           fmt(P_k[["8"]], 3), " (k = 8), ",
           fmt(P_k[["10"]], 3), " (k = 10); SE(p_hat) = ",
           fmt(ssd$se_p[ssd$N == Nmax], 4), ", still falling as N^(-1/2)"),
    paste0("1 - D = a + c/N with a = ", fmt(ab[[1]], 4), ", c = ", fmt(ab[[2]], 3),
           " (grid fit). N90 of D is ", tr_lo[1, "D"], " to ", tr_lo[3, "D"],
           " depending on where the grid starts. The neutral loss (1 - H)/N is ",
           fmt(0.875 / 90, 4), " at N = 90 and ", fmt(0.875 / 270, 4), " at N = 270"),
    "Does not create diversity, only avoids losing it",
    paste0("Seed multiplication. Plants of the same line are not independent ",
           "replicates: their coancestry is (1 + F)/2 = ",
           (1 + F_F3) / 2, " with F = F^(2) = ", F_F3,
           " (F1 as base)")),
  check.names = FALSE))

#' 
#' $F$ in the last row is the inbreeding coefficient in the convention of
#' @sec-hp-cycle: $F^{(t)}$ after $t$ selfings, so an F3 plant has
#' $F^{(2)} = 1 - (1/2)^2$, with the F1 as the base generation (the coefficient itself is defined in @sec-hp-inbreeding).
#' 
#' ::: {#wrn-sizing-neq .callout-warning}
#' ## On the "equivalent N"
#' 
#' $N_{eq} = (1 - H)/(1 - D)$ answers "how many F4 lines without distortion would
#' give the diversity actually observed". It is a **communication device, not a
#' Wright effective size**: it converts a deterministic bias into a drift
#' equivalent. Use it to compare scenarios; never substitute it into an $N_e$
#' formula.
#' :::
#' 
#' ## Where this connects {#sec-sizing-connects}
#' 
#' The rest of the book works on one kernel: molecular coancestry $f$
#' (@sec-coancestry) and gene diversity $GD = 1 - \theta$ (@eq-hp-gd, derived in
#' @sec-identity). An F4 panel can be put through it, and this section measures two
#' things about the result: the identity between $D$ and $GD$, and what a selection
#' of lines from the panel can and cannot do to $GD$ (@tbl-sizing-bridge).
#' 
#' **Scope of the bridge.** The later chapters budget the $GD$ of *hybrids* formed
#' from lines of two pools, against a frozen base $p_0$ (A6) and a random-subset
#' reference, under A2 (inbred parents, so $GD_{WI} = 0$), A5 (independent loci) and
#' A8 (the teaching scale), the assumptions declared in @sec-era-programme. The panel here departs from each of
#' A2, A5 and A8, and from A6: its lines carry
#' $H = 0.125$, so $GD_{WI} > 0$ at the line level; its markers are linked (SA4);
#' its frequency base is the panel itself and $D$ divides by the cross's own maximum
#' 0.5, not by a frozen base. What this section establishes is the line-level quantity
#' of one derived panel, not the quantity the later chapters budget.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-bridge
#| tbl-cap: "One live SSD F4 panel per $N$ F2 plants (column n_F2; 10 cM map, distortion active, seed 3 + $N$): diversity retained $D$, mean molecular coancestry $\\theta$ over all pairs of lines with self included, $GD = 1 - \\theta$ and $N_s = 1/(2\\theta)$, frequency base the panel itself. fixed: fraction of markers fixed in the panel; bound: $(1 - \\text{fixed})/2$. The subset comparison on the same panels is in @tbl-sizing-bridge-subsets."
map_br  <- build_map(spacing_cM = 10)
dist_br <- make_distortion(map_br, active = TRUE)
n_sub <- 10   # lines selected from each panel (scenario value)
stopifnot(n_sub == 10)  # "subsets of 10 lines" in the caption

bridge <- do.call(rbind, lapply(c(30, 120, 480), function(n) {
  set.seed(3 + n)
  pop <- run_scheme("ssd", n, map_br, dist_br, opt = f2_opt)
  X   <- t((pop$H1 + pop$H2) / 2)          # lines x markers, 0/0.5/1
  f   <- molecular_coancestry(X)
  th  <- mean(f)                           # all pairs, self included
  p   <- panel_freq(pop)
  gd_of <- function(i) 1 - mean(f[i, i, drop = FALSE])
  sel <- integer(0)                        # greedy: add the line that lowers theta most
  for (j in seq_len(n_sub)) {
    cand <- setdiff(seq_len(n), sel)
    th_c <- vapply(cand, function(i) mean(f[c(sel, i), c(sel, i)]), numeric(1))
    sel  <- c(sel, cand[which.min(th_c)])
  }
  set.seed(100 + n)
  rnd <- replicate(200, gd_of(sample.int(n, n_sub)))
  fd <- mean(diag(f)); fo <- (sum(f) - sum(diag(f))) / (n * (n - 1))  # self and between lines
  data.frame(n_F2 = n, D = diversity_retained(p), theta = th, GD = 1 - th,
             Ns = 1 / (2 * th), fixed = mean(p == 0 | p == 1),
             GD_random = mean(rnd), GD_random_sd = stats::sd(rnd),
             GD_greedy = gd_of(sel), bound = (1 - mean(p == 0 | p == 1)) / 2,
             f_d = fd, f_o = fo, penalty = (1 / n_sub - 1 / n) * (fd - fo))
}))
bridge$alpha_greedy <- (bridge$GD_random - bridge$GD_greedy) / bridge$GD_random
stopifnot(isTRUE(all.equal(bridge$GD, bridge$D / 2)),
          isTRUE(all.equal(bridge$Ns, 1 / (2 - bridge$D))),
          all(bridge$GD_greedy <= bridge$bound + 1e-12),
          # a random subset of n_sub lines is E[GD] = GD(panel) - (1/n_sub - 1/n)(f_d - f_o)
          abs(bridge$GD - bridge$GD_random - bridge$penalty) <
            4 * bridge$GD_random_sd / sqrt(200),
          all(bridge$GD_greedy <= bridge$GD))   # the sentence on the chapter's seeds
knitr::kable(fmt(bridge[c("n_F2", "D", "theta", "GD", "Ns", "fixed", "bound")], 4))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-sizing-bridge-subsets
#| tbl-cap: "Subsets of 10 lines from the panels of @tbl-sizing-bridge (column n_F2). GD_random (s.d.): mean (s.d. in parentheses) of $GD$ over 200 random subsets of 10 lines (seed 100 + n_F2); GD_greedy: $GD$ of 10 lines chosen by greedy minimisation of $\\theta$ of the subset; GD: $GD$ of the whole panel; bound: $(1 - \\text{fixed})/2$; penalty: $(1/10 - 1/n_{F2})(\\bar f_d - \\bar f_o)$, the finite-set deficit of a random subset of 10 lines against the panel ($\\bar f_d$ the mean coancestry of a line with itself, $\\bar f_o$ the mean over pairs of distinct lines), which the chunk asserts equals GD - GD_random within four standard errors of GD_random; alpha_greedy: $\\alpha$ of the greedy subset against the random subsets of the same size, (GD_random - GD_greedy)/GD_random (@eq-catalogue-alpha, with the mean of the 200 random subsets as the reference)."
knitr::kable(data.frame(
  n_F2 = bridge$n_F2,
  `GD_random (s.d.)` = paste0(fmt(bridge$GD_random, 4), " (",
                              fmt(bridge$GD_random_sd, 4), ")"),
  GD_greedy = fmt(bridge$GD_greedy, 4), GD = fmt(bridge$GD, 4),
  bound = fmt(bridge$bound, 4), penalty = fmt(bridge$penalty, 4),
  alpha_greedy = fmt(bridge$alpha_greedy, 3), check.names = FALSE))

#' 
#' $D$, the chapter's own diversity-retained statistic, and $GD$, the quantity the
#' later chapters constrain, are the same quantity up to a factor:
#' $GD = D/2$ exactly, asserted in the chunk. With the 0/0.5/1 coding and
#' $\theta$ the mean of the molecular coancestry over all pairs of lines, self
#' included [@caballero2002], $\theta$ averages $p^2 + (1-p)^2$ over markers, so
#' $GD = 1 - \theta$ is the mean of $2p(1-p)$, which is $D/2$ because $D$ divides
#' the same mean by its maximum 0.5. The frequency base is the F4 panel itself.
#' 
#' *What the panel's $GD$ limits.* A locus fixed in the panel is fixed in every
#' subset of its lines, so $GD$ of any subset is at most $(1 - \text{fixed})/2$
#' (the `bound` column of @tbl-sizing-bridge-subsets, asserted in the chunk that builds @tbl-sizing-bridge). The fraction of markers fixed is
#' `r fmt(max(bridge$fixed), 3)` at most in these three panels (10 cM map,
#' distortion active), so the bound is not the binding limit here. The measured
#' statement is narrower: on each of the three panels the greedy choice of
#' `r n_sub` lines reaches $GD$ = `r fmt(min(bridge$GD_greedy), 3)` to
#' `r fmt(max(bridge$GD_greedy), 3)`, against `r fmt(min(bridge$GD), 3)` to
#' `r fmt(max(bridge$GD), 3)` for the whole panel and
#' `r fmt(min(bridge$GD_random), 3)` to `r fmt(max(bridge$GD_random), 3)` for random
#' subsets of the same size. In these three panels the greedy subset did not exceed
#' the $GD$ of its panel (asserted in the chunk, for these three seeds). That statement
#' is close to implied by the subset size: a subset of `r n_sub` lines carries a
#' finite-set deficit against its panel, $(1/`r n_sub` - 1/n)(\bar f_d - \bar f_o)$ in
#' the notation of @tbl-sizing-bridge-subsets, equal to
#' `r paste(fmt(bridge$penalty, 4), collapse = ", ")` on the three panels against an observed
#' panel-minus-random difference of
#' `r paste(fmt(bridge$GD - bridge$GD_random, 4), collapse = ", ")`, so greedy
#' minimisation of $\theta$ has that much to recover before it reaches the panel's
#' $GD$. The comparison that carries information is with random subsets of the same
#' size: the $\alpha$ of the greedy subset against them is
#' `r paste(fmt(bridge$alpha_greedy, 3), collapse = ", ")` (negative: more diverse
#' than a random subset, @eq-catalogue-alpha, @sec-baseline). Three panels, one subset
#' size, one distorter configuration and a heuristic that is not an exact optimum
#' do not establish a ceiling, and other seeds were not drawn. What is certain is the
#' conditional statement: no selection of lines restores an allele that the panel
#' does not carry.
#' 
#' ::: {.callout-note}
#' ## $N_s$ on these panels
#' 
#' The status number is $N_s = 1/(2\theta) = 1/(2 - D)$, between
#' `r fmt(min(bridge$Ns), 3)` and `r fmt(max(bridge$Ns), 3)` in @tbl-sizing-bridge
#' whatever the sizing, and bounded above by 1 because $D \leq 1$. On molecular
#' coancestry at biallelic loci $\theta \in [1/2, 1]$, so $N_s \in [1/2, 1]$ for
#' *every* set of lines, one cross or many (@sec-ns): $N_s$ is a monotone
#' rescaling of $\theta$, not a head count, and no pooling of crosses would make it
#' one. The values in @tbl-sizing-bridge are correct rather than broken; $N_s$ is a
#' monotone function of $D$ and carries no information that $D$ does not, compressed
#' into $[1/2, 1]$, so use $D$ and $GD$ to compare sizing scenarios.
#' :::
#' 
#' @sec-stages measures how the loss is distributed across stages S2 to S4
#' (@tbl-hp-stages); it does not vary the number of plants per cross, and this
#' chapter measures no cost, so what "more plants" would cost against what it buys
#' is not established here. @sec-limits asks a different question, about the usable
#' variance of a selected population rather than about the plants needed to sample a
#' panel: it finds that a change in allele frequency is permanent in its runs, with no
#' mutation, migration or germplasm injection, whereas the covariance between loci
#' that selection builds is reduced by recombination.
