#' # Diversity metrics in the genomic era {#sec-genomic-era}
#' 
# 05-genomic-era -- standalone script of the chapter 05-genomic-era.qmd
# Book: https://ederdbs.github.io/QG/05-genomic-era.html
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
P0   <- pool_freqs(L / 2, pool)

#' 
#' A diversity metric can only be judged against a population whose drift and
#' inbreeding are known independently of the metric. This chapter follows the
#' Simulation part, which generated populations, and turns to measuring their
#' diversity. It opens its part because the assumptions A1-A8 and the two
#' lenses declared here are cited by most of the chapters that follow; the null and
#' baseline it uses (@sec-baseline) come after it and are cited where they are used.
#' The live examples use two things from the Simulation part, the lines and hybrids
#' of `simulate_lines()` and `simulate_data()` (@sec-simulating-crosses), which are the
#' candidate set of every selection in this chapter, and one frequency-level drift model,
#' `pool_traj()` of @sec-era-step4, written here. The F4 panels of @sec-sizing, the
#' backcross populations of @sec-backcross and the AlphaSimR cycles of
#' @sec-alphasimr are not measured in this chapter. A1-A8 are declared in
#' @sec-era-programme (@sec-hybrid-programme restates them), and each of the four
#' Simulation chapters places itself against them in its own words; the four
#' placements differ. The generator of @sec-simulating-crosses meets A1, A2, A5, A7
#' and A8. @sec-sizing uses A2 for the parents and departs from A5 and A8.
#' @sec-backcross holds A2 for the recurrent parent, does not meet A3 and drops A5
#' in its main body. @sec-alphasimr keeps A1, A3 and A4, relaxes A2 for the founders
#' and the linkage-equilibrium half of A5, and departs from A8. This chapter takes
#' none of those placements over: each is read in the chapter that makes it.
#' 
#' In classical theory, inbreeding measured as **loss of heterozygosity** and
#' inbreeding measured as **drift of allele frequencies** are the same thing.
#' @meuwissen2020 show that inside genomic optimal-contribution schemes they stop
#' being the same thing, and can diverge badly, whenever diversity is controlled
#' through **identity by state** (IBS) on a marker panel. Only when control is through
#' **identity by descent** (IBD) is the classical equivalence restored.
#' 
#' The practical consequence is uncomfortable:
#' 
#' > You hit exactly the target you wrote into the optimiser's constraint, and you
#' > pay an unmonitored price in the metric you did not write.
#' 
#' That sentence is the result of @meuwissen2020 for their schemes, not a general
#' law. If you constrain $\tfrac{1}{2}\mathbf{c}'\mathbf{G}\mathbf{c}$ using a
#' VanRaden $\mathbf{G}$ [@vanraden2008], you are constraining **drift**. The loss of
#' heterozygosity in your germplasm may be running at a different rate, in either
#' direction, from the one you believe you are controlling. In their panels the
#' `G_VR2` constraint met its drift target on the panel it was computed on, and on the
#' unmonitored panel N both lenses exceeded the target (@tbl-era-reference-results).
#' No optimiser constrained on `G_VR2` is run in this book, and for the one scheme
#' this chapter does run, the max-diversity greedy as a `G_0.5` stand-in, the
#' full-panel drift excess is not measurable (@sec-era-step2).
#' 
#' This chapter is written for one kind of programme, stated in full in
#' @sec-era-programme: an allogamous, maize-type hybrid programme running
#' reciprocal recurrent selection over two heterotic pools. The first half defines
#' the metrics; the second half is the sequence of steps that puts them into a
#' cycle report, with the check and the failure mode of each step.
#' 
#' ## The programme this chapter is written for {#sec-era-programme}
#' 
#' Every number in this chapter is computed under these assumptions. They are declared here
#' because several of the results are false outside them. @sec-hybrid-programme
#' describes the programme itself, stage by stage; this section states only what
#' every number in this chapter assumes about it.
#' 
#' **A1. The species is allogamous and the product is an F1 hybrid.** Maize-type:
#' two heterotic pools, A and B, crossed to produce single-cross hybrids. The
#' commercial product carries the heterozygosity; the parents do not. Nothing here
#' is addressed to a self-pollinated crop whose product is a line, and nothing here
#' is addressed to a programme whose commercial unit is a synthetic or a population
#' cross -- both change which quantity is the product and therefore which loss
#' matters.
#' 
#' **A2. Parent lines are fully inbred, by doubled-haploid (DH) induction or by selfing to fixation.**
#' This is a property of the *programme*, not of the mating system: an allogamous
#' crop bred for hybrids still delivers inbred parents. In this simulation the
#' lines are homozygous at every locus, which the coancestry kernel reports exactly
#' (@tbl-era-inbred-check):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-inbred-check
#| tbl-cap: "Assumption A2 on the teaching-scale lines and hybrids. het_fraction_lines: share of line genotype values equal to 0.5; self_coancestry_min: smallest diagonal element of the line coancestry matrix; het_fraction_F1: share of hybrid genotype values equal to 0.5; twice_GD_WI_hyb: 2 GD_WI_hyb over all N hybrids. The first two are asserted equal to 0 and 1 and the last two equal to each other. Dimensionless, six decimals."
inb <- c(het_fraction_lines   = mean(L / 2 == 0.5),
         self_coancestry_min  = min(diag(molecular_coancestry(L / 2))),
         het_fraction_F1      = mean(ctx$X == 0.5),
         twice_GD_WI_hyb      = 2 * gd_partition(seq_len(ctx$N), ctx)[["GD_WI_hyb"]])
stopifnot(inb[["het_fraction_lines"]] == 0, inb[["self_coancestry_min"]] == 1,
          isTRUE(all.equal(inb[["het_fraction_F1"]], inb[["twice_GD_WI_hyb"]])))
fmt(as.data.frame(t(inb)), 6)

#' 
#' Line heterozygosity is zero and every line's self-coancestry is 1, so
#' individual-level inbreeding coefficients are 1 by construction and carry no
#' management information. The F1s carry
#' `r fmt(mean(ctx$X == 0.5), 3)` of their loci heterozygous, and that fraction is
#' exactly twice `GD_WI_hyb` -- the identity of @sec-heterosis-hybrid-identity, whose @eq-het-wi-hyb then ties $2\,GD_{WI\text{-}hyb}$ to $GD_T + GD_{BS}$. **The
#' manageable quantity is therefore an allele frequency in a pool, never a
#' homozygosity within an individual.** Every later section is computed on
#' frequencies.
#' 
#' **A3. Germplasm is recycled within pool; only information crosses the pool
#' boundary.** Lines are chosen on hybrid performance against the opposite pool
#' and recycled inside their own pool, the loop @sec-hp-cycle describes stage by
#' stage. (The book takes the tester-based scheme from @kadoumi2025, who trace it to
#' @hull1945 and cite @comstock1949 for its outcome (@sec-hp-cycle); this chapter takes
#' nothing from @comstock1949 beyond its existence and title, "A breeding procedure
#' designed to make maximum use of both general and specific combining ability", as
#' @sec-heterosis-gca-sca does.) A DH taken from an
#' $A \times B$ F1 would be a blend of both pools and would destroy the heterotic
#' pattern, so it never happens. `run_cycles()` in @sec-cycles implements this loop
#' in reduced form: recycling is driven by line usage in the selected hybrids, with
#' no trials and no S3, and the index known without error (its assumptions C7 and
#' C8 in @sec-cycles, which @sec-hp-cycle also states).
#' 
#' **A4. Cycles are discrete.** Pool sizes are constant across cycles and no
#' generation overlap is modelled. Real programmes overlap cycles and reuse the
#' same line for years, which makes a cycle index a poor clock for any
#' $\Delta F$ read off it. This chapter neither models nor measures that bias. No
#' chapter of the book measures it either: @sec-programme simulates an overlapping
#' line pipeline, so it does model the overlap, and because the cycles overlap it
#' reports a stock after 15 years and a gain per year and computes no per-cycle rate,
#' so the size of the bias is not estimated there. It is a limit of every rate
#' reported here, not a result.
#' 
#' **A5. Markers are biallelic, coded $0/0.5/1$** as the frequency of the
#' reference allele within the individual. Whether they are neutral depends on
#' which simulator produced them and on which row of a table reads them; the
#' statement "markers are neutral" is not made without that qualification, and it
#' is not true of this chapter's own data in general. Three cases:
#' 
#' - *Frequency-level toys* (`pool_traj()` of @sec-era-step4, the minor-allele-frequency (MAF) weight rule of
#'   @tbl-era-maf-weight): no trait exists, so nothing is selected on one. Neutral
#'   by construction.
#' - *Selections on `ctx <- simulate_data(book_cfg)`*: that simulator draws a marker
#'   effect on each of three traits at **every** marker
#'   (@sec-simulating-crosses). The truncation, balanced (`w = 1`), capped and
#'   index-weighted selections select on an index of those traits, so the markers
#'   their metrics read are themselves under selection. The max-diversity plan
#'   (`w = 0`) never reads the index, but its metrics are still read on markers that
#'   carry trait effects.
#' - *`run_cycles()`* of @sec-cycles does not use `simulate_data()`: it draws
#'   `simulate_pools()` with a finite number of quantitative trait loci (QTL; `n_qtl = 300` by default).
#' 
#' A consequence stated as a limit of this chapter: wherever `simulate_data()` is
#' the source, the marker panel and the set of causal loci are the same set. The
#' gap between a marker panel and the causal loci it samples (the
#' marker-versus-QTL gap) is not modelled and not measured here; the only
#' treatment of it in this chapter is the report of the four panels of
#' @meuwissen2020 (their Methods), none of which is reproduced.
#' 
#' Markers are in linkage equilibrium within pool in the *founding draw*, because
#' each line's genotype is drawn independently per locus (`simulate_lines()`);
#' lines recycled under A3 share ancestors, and that independence no longer
#' describes them. Linkage equilibrium is expected to make the audit step of @sec-era-step5 a
#' best case, because the audit half is then as independent of the managed half as a
#' split can be; no run with linkage disequilibrium measures that expectation, and it
#' is said again where the number is reported.
#' 
#' **A6. The frequency base $p_0$ is frozen at the founding cycle** and never
#' recomputed. This is `ctx$p0`, computed by `build_ctx()` at the founding cycle and stored. @sec-era-step1 is that
#' step and measures what happens without it.
#' 
#' **A7. No dominance enters any metric in this chapter.** $\theta$, gene diversity
#' $GD = 1 - \theta$ and $\alpha$ are functions of allele frequencies alone. The dominance side of the
#' same germplasm -- what the divergence between pools is worth in heterosis -- is
#' @sec-heterosis, and the two must not be mixed inside one constraint.
#' 
#' **A8. The scale is the book's teaching scale**: `r book_cfg$n_pool_A` +
#' `r book_cfg$n_pool_B` lines, `r book_cfg$m` markers, `r ctx$N` hybrids in the
#' full factorial. Two other scales are named in this book and no chunk of this chapter runs either:
#' the programme size the package declares as production (71 + 71 lines, 25000
#' markers; `R/00_data.R`), and the `sim_config` default that `inst/scripts/` run
#' (50 + 50 lines, 5000 markers), which several chapters also call the production
#' scale. Where a result is scale-dependent, it says so.
#' 
#' ## Three lenses, not three synonyms
#' 
#' @tbl-era-lenses sets out what each lens sees, the inbreeding coefficient that
#' reads it and the relationship matrices built on it.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-lenses
#| tbl-cap: "The three lenses of the section title, plus the hybrid of two of them: G_ROH (runs of homozygosity, ROH) reads homozygosity and is interpreted as IBD, which is why it gets a row of its own and not a lens of its own. G_0.5 is attributed to @toro2014 by @meuwissen2020; the form 4f - 2J, an affine function of the matrix this book calls f (@sec-coancestry), is this book's algebra, asserted in @tbl-era-centering-vs-structure, not checked against @toro2014. G_LA is the relationship matrix from linkage analysis of @meuwissen2020 (IBD inferred from markers along the pedigree). G_i(p) is the intensity-based relationship matrix of @meuwissen2020, not the per-individual statistic G_i of @sec-subdivided."
#| echo: false
knitr::kable(data.frame(
  Lens = c("Drift", "Homozygosity", "IBD", "Hybrid"),
  `What the metric actually sees` = c(
    "squared allele-frequency change relative to a base",
    "proportion of heterozygosity remaining",
    "segments inherited by descent from a defined base",
    "haplotype homozygosity used as a proxy for IBD"),
  `Inbreeding metric` = c("F_drift", "F_hom", "F_IBD", "F_ROH"),
  `Relationship matrix` = c("G_VR2, G_VR1, G_i(p)", "G_0.5 (affine in molecular coancestry)",
                            "A, G_LA", "G_ROH"),
  check.names = FALSE))

#' 
#' ::: {.callout-warning}
#' ## Every inbreeding metric is a ratio to a reference population
#' 
#' Without explicitly declaring your base -- cycle 0 of the recurrent programme? a
#' landrace panel? the founding heterotic pool? -- none of the numbers in this chapter mean
#' anything. This is the commonest error in plant applications: using the *current*
#' generation's frequencies as the base, which zeroes the historical memory of
#' erosion. @sec-era-step1 shows what that mistake returns: not an attenuation but an
#' exact zero, which is a consequence of the definition (a base computed from the
#' selection is the selection's own frequencies) and is asserted there, not
#' measured.
#' :::
#' 
#' ## The metrics, one at a time
#' 
#' ### Rate of inbreeding and effective size
#' 
#' What you manage is not $F$ but its rate of accumulation, @eq-era-rate. $F$ is a
#' stock; $\Delta F$ is a flow.
#' 
#' $$\Delta F = \frac{F_t - F_{t-1}}{1 - F_{t-1}}, \qquad N_e = \frac{1}{2\Delta F}$$ {#eq-era-rate}
#' 
#' with $F_t \in (-\infty, 1]$ the inbreeding coefficient of cycle $t$ against the
#' frozen base (negative values are possible for $F_{hom}$, see @sec-era-fhom),
#' $\Delta F$ the per-cycle rate and $N_e$ the effective size it implies
#' [@falconer1996, Ch. 3-4].
#' 
#' Since $1 - F_t = (1 - \Delta F)^t$, a regression of $\log(1 - F_t)$ on $t$ has
#' slope $\log(1 - \Delta F)$, so $\Delta F = 1 - e^{\text{slope}}$ and
#' $-\text{slope}$ is only its first-order approximation. **The linearity of that
#' regression is itself a diagnostic:** in @meuwissen2020, $\log(1 - F_{drift})$
#' was approximately linear under every scheme, while $\log(1 - F_{hom})$ showed
#' marked curvature under some, notably the one based on ROH. Curvature means a
#' non-constant rate -- your $N_e$ target is not being met steadily.
#' 
#' A tropical maize recurrent programme targeting $N_e = 50$ per cycle needs
#' $\Delta F = 0.01$. Measuring $F$ only at cycle 8 and dividing by 8 hides the
#' possibility that cycles 1-3 were conservative and cycles 6-8 collapsed the base.
#' @sec-era-step4 fits the regression on a case where the answer is known in
#' advance, and then on one where the diagnostic has to fire.
#' 
#' ### `F_hom`, homozygosity-based {#sec-era-fhom}
#' 
#' The inbreeding coefficient $F$ is, in its classical definition [@wright1922, pp.
#' 333-334], the correlation between uniting gametes. Under random
#' drift in a closed population its consequence is
#' $H_t = H_0(1 - F_t)$, so $F$ is the proportional loss of heterozygosity relative
#' to the base [@falconer1996, Ch. 3]. The homozygosity lens takes that consequence
#' as its definition -- the fraction of heterozygosity already lost relative to the
#' base, @eq-era-fhom:
#' 
#' $$F_{hom} = 1 - \frac{1}{m}\sum_k \frac{2p_{t,k}(1 - p_{t,k})}{2p_{0,k}(1 - p_{0,k})}
#'           = 1 - \frac{1}{m}\sum_k \frac{H_{t,k}}{H_{0,k}}$$ {#eq-era-fhom}
#' 
#' with $p_{t,k} \in [0,1]$ the frequency of the reference allele at marker $k$ in
#' the population being scored, $p_{0,k} \in (0,1)$ the same frequency in the frozen
#' base, $H = 2p(1-p)$ the expected heterozygosity under random mating, and
#' $m$ the number of markers (written $N_{SNP}$ in @meuwissen2020, their Eq. 1A, where it is the
#' total marker count; the book's $m$ is used throughout). This book restricts the sum to markers polymorphic in the
#' base, because $H_{0,k} = 0$ makes the ratio undefined otherwise --
#' `freq_metrics()` does that with `keep <- ctx$p0 > eps & ctx$p0 < 1 - eps`, so $m$
#' then counts the markers kept -- and the restriction changes nothing against their result, since their own panels
#' were random samples of loci already segregating in the base population.
#' 
#' **It can be negative.** If management pushes frequencies toward 0.5,
#' heterozygosity rises above the base and the "inbreeding coefficient" goes below
#' zero. That is not a numerical error: it is the expected behaviour of any scheme
#' that maximises heterozygosity on the monitored panel.
#' 
#' It protects against inbreeding depression and the expression of deleterious
#' recessives in homozygosis. It is the right lens when the dominant risk is
#' *vigour* -- in this programme, the vigour of the segregating crossing block and
#' not of the fixed lines, which is a narrower claim than it looks and is qualified
#' at the end of this section.
#' 
#' #### What this lens is computed on, and what it is not
#' 
#' $F_{hom}$ as `freq_metrics()` computes it takes $p_t$ from
#' `colMeans(X[idx, ])`: the reference-allele frequency of the **merged** hybrid
#' set. With inbred parents that merged frequency is
#' $\bar p = (\tilde p_A + \tilde p_B)/2$, with $\tilde p_A$ and $\tilde p_B$ the
#' two pools' frequencies weighted by the line usage the selection induces (the same
#' quantity is written $p_{A,w}$, $p_{B,w}$ in @sec-heterosis). So the
#' $H_e$ column of the same call is $\overline{2\bar p(1 - \bar p)}$, which is
#' $GD_T = 1 - \bar f$ of the Caballero & Toro partition [@caballero2002]
#' (@sec-subdivided, @eq-gd-partition) *identically*, not approximately: $\bar f = (\theta_A + 2\theta_{AB} +
#' \theta_B)/4 = \overline{\bar p^2 + (1 - \bar p)^2}$ under A2.
#' 
#' **That is gene diversity of the notional merged pool, and it is not the
#' heterozygosity of the product.** The realised F1 heterozygosity is
#' $2\,GD_{WI\text{-}hyb}$ -- exactly, by the self-coancestry identity of
#' assumption A2 -- and on the full factorial it equals $GD_T + GD_{BS}$, the
#' between-pool component counted twice (@eq-het-wi-hyb of
#' @sec-heterosis-hybrid-identity, which also states its limit on selected subsets). The difference
#' between the two quantities is therefore $GD_{BS}$, which the $F_{hom}$ lens does
#' not carry, and which moves with the selection (@tbl-era-hom-two-levels for the
#' merged-pool quantities, @tbl-era-hom-two-levels-het for the hybrid-level ones).
#' The selectors are used here before the part that defines them: `sel_truncation()`
#' takes the 60 hybrids with the highest index, and `sel_greedy(ctx, 60, w)` adds hybrids
#' one at a time on the index weighted by `w` against the subset coancestry
#' (`w = 0`: coancestry only), as defined in @sec-combinatorial; only what they return
#' is used in this chapter.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-hom-two-levels
#| tbl-cap: "Merged-pool level of diversity for four 60-hybrid selections from the teaching-scale candidate set (@sec-era-programme, A8): one random draw (seed 31), the max-diversity greedy (`w = 0`), the index-weighted greedy (`w = 1`) and truncation on the index. He_merged and F_hom: `freq_metrics()` on the merged hybrid frequencies against the frozen base; GD_T and GD_BS: `gd_partition()`. All dimensionless."
set.seed(31)
sels <- list(random     = sample.int(ctx$N, 60),
             max_div    = sel_greedy(ctx, 60, w = 0),
             balanced   = sel_greedy(ctx, 60, w = 1),
             truncation = sel_truncation(ctx, 60))
two_levels <- t(sapply(sels, function(i) {
  gp <- gd_partition(i, ctx)
  fm <- freq_metrics(i, ctx)
  c(He_merged = fm[["He"]], GD_T = gp[["GD_T"]], F_hom = fm[["F_hom"]],
    GD_BS = gp[["GD_BS"]], F1_het = mean(ctx$X[i, ] == 0.5),
    two_GD_WI_hyb = 2 * gp[["GD_WI_hyb"]],
    GD_T_plus_BS = gp[["GD_T"]] + gp[["GD_BS"]])
}))
stopifnot(isTRUE(all.equal(two_levels[, "He_merged"], two_levels[, "GD_T"])),
          isTRUE(all.equal(two_levels[, "F1_het"], two_levels[, "two_GD_WI_hyb"])))
# On the full factorial 2 GD_WI_hyb == GD_T + GD_BS (@sec-heterosis-hybrid-identity).
gp_full <- gd_partition(seq_len(ctx$N), ctx)
stopifnot(isTRUE(all.equal(2 * gp_full[["GD_WI_hyb"]],
                           gp_full[["GD_T"]] + gp_full[["GD_BS"]])))
fmt(as.data.frame(two_levels[, c("He_merged", "GD_T", "F_hom", "GD_BS")]), 4)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-hom-two-levels-het
#| tbl-cap: "Hybrid level of diversity for the four selections of @tbl-era-hom-two-levels. F1_het: fraction of heterozygous loci in the selected hybrids; two_GD_WI_hyb: twice the hybrid-level within-individual gene diversity (`gd_partition()`); GD_T_plus_BS: GD_T + GD_BS of @tbl-era-hom-two-levels. All dimensionless."
fmt(as.data.frame(two_levels[, c("F1_het", "two_GD_WI_hyb", "GD_T_plus_BS")]), 4)

#' 
#' The ranking of @tbl-era-hom-two-levels is read against a **resampled** null
#' (@tbl-era-hom-two-levels-null), not against the single `random` row, for the reason @sec-era-step2 makes explicit. The null is the
#' package's `null_distribution()` (@sec-baseline; @sec-catalogue-null reads eight of
#' the metrics against it, a chapter that comes after this one and is used here before it
#' is reached): random 60-hybrid subsets, the same object
#' @sec-era-step2 reuses. Realised F1 heterozygosity is $2\,GD_{WI\text{-}hyb}$,
#' asserted in @tbl-era-inbred-check, so its null is read off the `GD_WI_hyb` column:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-hom-two-levels-null
#| tbl-cap: "Random-subset null for the selections of @tbl-era-hom-two-levels: mean and standard deviation of F_hom, GD_BS and realised F1 heterozygosity (twice GD_WI_hyb) over `B_full = 1000` random 60-hybrid subsets (`null_distribution()`, seed 7), then each selection's z-score against that null, in null standard deviations."
null60 <- null_distribution(ctx, 60, B = 2000, B_full = 1000, seed = 7)
nl <- cbind(F_hom  = null60$full[, "F_hom"],
            GD_BS  = null60$full[, "GD_BS"],
            F1_het = 2 * null60$full[, "GD_WI_hyb"])
z_two <- sapply(colnames(nl), function(k)
  (two_levels[, k] - mean(nl[, k])) / stats::sd(nl[, k]))
share_two <- sapply(colnames(nl), function(k)
  sapply(two_levels[, k], function(v) mean(nl[, k] >= v)))
dimnames(share_two) <- dimnames(z_two)
fmt(rbind(null_mean = colMeans(nl), null_sd = apply(nl, 2, stats::sd),
          as.data.frame(z_two)), 4)

#' 
#' Two identities hold to machine precision in @tbl-era-hom-two-levels and
#' @tbl-era-hom-two-levels-het, and the `stopifnot()`
#' enforces both on every render: $H_e = GD_T$, and the realised F1 heterozygosity
#' equals $2\,GD_{WI\text{-}hyb}$. The third comparison is *not* an identity on a
#' selected subset: $GD_T + GD_{BS}$ departs from the realised heterozygosity by at
#' most `r sprintf("%.4f", max(abs(two_levels[, "GD_T_plus_BS"] - two_levels[, "F1_het"])))`
#' across these four rows, because $GD_T$ and $GD_{BS}$ are computed from line-usage
#' weights -- what a random re-pairing of the selected parents would give -- while
#' $GD_{WI\text{-}hyb}$ scores the pairs actually chosen (@sec-heterosis states the
#' same limit from the other side).
#' 
#' Now read the ranking. The table has three distinct plans, not four: `balanced`
#' (`w = 1`) returns exactly the truncation set, as @sec-era-step2 shows, so the
#' two rows are identical in every column of both tables. On this candidate set
#' (data seed 1) truncation has the **highest** $F_{hom}$ of the three,
#' `r fmt(two_levels["truncation", "F_hom"], 4)`, which is
#' `r fmt(z_two["truncation", "F_hom"], 1)` null s.d. above the resampled mean of
#' `r fmt(mean(nl[, "F_hom"]), 4)` and on the usual reading is "most heterozygosity
#' lost". Its realised F1 heterozygosity is
#' `r fmt(two_levels["truncation", "F1_het"], 4)` against a null mean of
#' `r fmt(mean(nl[, "F1_het"]), 4)`, z = `r fmt(z_two["truncation", "F1_het"], 2)`,
#' reached or exceeded by `r fmt(100 * share_two["truncation", "F1_het"], 1)`% of the
#' `r nrow(nl)` resampled subsets. That is one founder draw, and the unit of
#' replication of this simulation is the founder draw, so the sign of that z is
#' tested on twenty of them in @tbl-era-seeds-z before anything is inferred from it.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-seeds-z
#| tbl-cap: "Twenty founder draws (data seeds 1 to 20; `simulate_data()` with the book configuration and `seed` replaced) for the three z-scores that carry the argument of this section: realised F1 heterozygosity of the truncation selection (z_trunc_F1het), realised F1 heterozygosity of the max-diversity greedy (z_maxdiv_F1het) and F_hom of the truncation selection (z_trunc_Fhom). Each z is against its own random-subset null of 60 hybrids (`null_distribution()`, `B_full = 300`, seed 7), in null standard deviations. Rows: smallest, median and largest z over the 20 draws, then the number of draws with z < 0, z > 2 and z < -2. The null here has 300 subsets per draw, against the 1000 of @tbl-era-hom-two-levels-null."
seed_z <- t(vapply(1:20, function(s) {
  cx <- simulate_data(utils::modifyList(book_cfg, list(seed = s)))
  nlf <- null_distribution(cx, 60, B = 200, B_full = 300, seed = 7)$full
  het0 <- 2 * nlf[, "GD_WI_hyb"]
  zz <- function(v, ref) (v - mean(ref)) / stats::sd(ref)
  het <- function(i) 2 * gd_partition(i, cx)[["GD_WI_hyb"]]
  tr <- sel_truncation(cx, 60)
  c(z_trunc_F1het  = zz(het(tr), het0),
    z_maxdiv_F1het = zz(het(sel_greedy(cx, 60, w = 0)), het0),
    z_trunc_Fhom   = zz(freq_metrics(tr, cx)[["F_hom"]], nlf[, "F_hom"]))
}, numeric(3)))
fmt(rbind(min = apply(seed_z, 2, min), median = apply(seed_z, 2, stats::median),
          max = apply(seed_z, 2, max),
          n_below_0 = colSums(seed_z < 0), n_above_2 = colSums(seed_z > 2),
          n_below_minus2 = colSums(seed_z < -2)), 2)

#' 
#' Result. Over the twenty draws the z of the truncation selection's realised F1
#' heterozygosity ranges from `r fmt(min(seed_z[, "z_trunc_F1het"]), 2)` to
#' `r fmt(max(seed_z[, "z_trunc_F1het"]), 2)`; it is negative in
#' `r sum(seed_z[, "z_trunc_F1het"] < 0)` of 20, above 2 in
#' `r sum(seed_z[, "z_trunc_F1het"] > 2)` and below $-2$ in
#' `r sum(seed_z[, "z_trunc_F1het"] < -2)`. Data seed 1, the draw used everywhere
#' else in this chapter, is one of the positive ones. The $F_{hom}$ z of truncation
#' is above 0 on `r sum(seed_z[, "z_trunc_Fhom"] > 0)` of 20 draws (smallest
#' `r fmt(min(seed_z[, "z_trunc_Fhom"]), 1)`), and the z of the max-diversity plan's
#' realised F1 heterozygosity is above 0 on
#' `r sum(seed_z[, "z_maxdiv_F1het"] > 0)` of 20 (smallest
#' `r fmt(min(seed_z[, "z_maxdiv_F1het"]), 1)`).
#' 
#' Interpretation. The measurements support two statements and no third. (i)
#' $F_{hom}$ and realised F1 heterozygosity are different quantities and can
#' disagree strongly: on data seed 1 the max-diversity plan has $F_{hom}$ at
#' z = `r fmt(z_two["max_div", "F_hom"], 1)` and F1 heterozygosity at
#' z = `r fmt(z_two["max_div", "F1_het"], 1)`, and truncation has a high
#' $F_{hom}$ z on every draw while its F1 heterozygosity z changes sign across
#' draws. (ii) Whether truncation on the index leaves the hybrids *more or less*
#' heterozygous than random subsets has no consistent sign at this scale: it
#' depends on the founder draw, split as the counts of @tbl-era-seeds-z show. The statement that
#' truncation hybrids are more heterozygous than random ones, and the mechanism that
#' would explain it (the $A \times B$ pairs kept being more heterozygous than random
#' pairs), are therefore **not** claimed. The `random` row, a single subset, sits at
#' z = `r fmt(z_two["random", "F1_het"], 2)` on the same column and is no control
#' either. What limits these inferences is the number of draws (20), the scale
#' (`r book_cfg$n_pool_A` + `r book_cfg$n_pool_B` lines, `r book_cfg$m` markers) and
#' the single subset size of 60; none was varied. $GD_{BS}$ is not evidence on the
#' pairs actually kept: it is computed from line-usage weights, not from the pairs
#' (@sec-era-fhom). On data seed 1 it ranks truncation and the max-diversity plan in the
#' opposite order to F1 heterozygosity -- truncation $GD_{BS}$ at
#' z = `r fmt(z_two["truncation", "GD_BS"], 1)` against F1 heterozygosity at
#' z = `r fmt(z_two["truncation", "F1_het"], 2)`, the max-diversity plan $GD_{BS}$ at
#' z = `r fmt(z_two["max_div", "GD_BS"], 2)` against
#' z = `r fmt(z_two["max_div", "F1_het"], 2)` -- and the rise of $GD_{BS}$ under
#' truncation is, mostly, the usage-concentration effect @sec-era-step6 derives and,
#' with a permutation control, checks on twenty draws, not all of which lie within 2 s.d. of
#' the control.
#' 
#' Within a heterotic pool under reciprocal recurrent selection, $F_{hom}$ on the
#' *pool's* own frequencies is still the right lens for one thing, and that one
#' thing is narrower than it is usually stated to be. It is the **segregating
#' crossing block**, which is not inbred and in which inbreeding depression is
#' therefore expressed:
#' $ID = 2F\sum_k d_k p_k q_k$ [@falconer1996, Ch. 14], with $d_k$ the dominance
#' effect at locus $k$, $p_k$ and $q_k = 1 - p_k$ the pool's current
#' frequencies, and $F \in [0,1]$ the block's inbreeding coefficient relative to
#' random mating at those same *current* frequencies -- which is **not** the $F_t$
#' of this chapter's two lenses, measured against the frozen base $p_0$, and the
#' two must not be substituted for one another. @sec-heterosis-id verifies that
#' quantity against `heterosis_partition()`'s shared term. It is built from the
#' same per-locus product $p_k q_k$ that $F_{hom}$ aggregates -- but weighted by
#' $d_k$, which $F_{hom}$ does not carry, so $F_{hom}$ locates the erosion and
#' does not price it.
#' 
#' It does **not** anticipate the per-se value of the inbred lines themselves.
#' Under A2 a line has no heterozygous locus, so its dominance contribution is
#' exactly zero whatever the pool's frequencies are -- @sec-heterosis-id shows that
#' exact zero, as algebra that on the 0/1 lines of the simulation tests nothing about
#' the pool -- and a fully homozygous genotype's value is therefore the
#' additive sum $\sum_k a_k (2x_{ik} - 1)$ alone, the genotypic-value model of
#' @sec-heterosis with $x_{ik} \in \{0, 1\}$ at every locus and $a_k$ the per-locus
#' additive effect. Its pool mean moves with the frequencies in whichever direction
#' they move, so there is no directional decline there for $F_{hom}$ to anticipate. It also says nothing about between-pool
#' divergence (@sec-heterosis). Computed
#' instead on the homozygosity of individual inbred parents it is 1 by construction
#' -- assumption A2 -- and is **useless for management**. The mating system of the
#' species does not rescue that: an inbred maize line is as fixed as an inbred wheat
#' line. What distinguishes the hybrid programme is that the pool of lines can be
#' intermated, so the pool has a frequency vector worth managing even though none of
#' its members does.
#' 
#' ### `F_drift`, drift-based {#sec-era-fdrift}
#' 
#' $$F_{drift} = \frac{1}{m}\sum_k \frac{(p_{t,k} - p_{0,k})^2}{p_{0,k}(1 - p_{0,k})}$$ {#eq-era-fdrift}
#' 
#' with the same symbols as @eq-era-fhom [@meuwissen2020].
#' 
#' **Never negative.** It has the algebraic form of the standardised-variance
#' definition of $F_{ST}$ -- a variance of allele frequencies divided by
#' $p_0(1-p_0)$ -- which is how @meuwissen2020 relate it ("similar to the definition
#' of $F_{ST}$", their text after Eq. 1B, citing @holsinger2009, who separate that
#' definition from the several other quantities carrying the same name). The
#' priority of that form is not claimed here, and no paper of Wright's is cited for
#' it. $F_{drift}$ differs from it in what is partitioned, not in the form: here the
#' variance is of one population's frequencies *through time* around the frozen
#' base $p_0$, in the other it is of a set of populations *in space* around their
#' mean. The $F_{ST}$ column of this chapter is the spatial one; it is defined once, and
#' distinguished from $F_{BN}$ and from `Fst_Wright`, in @sec-era-step6
#' (@tbl-era-s1-identity).
#' $F_{drift}$ is exactly the quantity constrained when `G_VR2` goes into the
#' optimiser, `G_VR2` being the standardised matrix whose loci enter with equal
#' weight [@meuwissen2020, their text after Eq. 1B]. The `vanraden_G()` of this book
#' is the other parametrisation, the ratio-of-sums form of @eq-vanraden-g
#' (@sec-coancestry), which is of the `G_VR1` type: the quantity it constrains is the
#' ratio-of-sums counterpart of $F_{drift}$ (@eq-g-subset-drift), which weights loci
#' by $2p_0(1-p_0)$ and is not equal to it. What this chapter says of `G_VR2` is
#' exact for Meuwissen's `G_VR2` and approximate for the book's `G`.
#' 
#' It protects against random change in phenotypic value for traits **outside** the
#' selection objective, against rare deleterious recessives rising to dangerous
#' frequencies, and against irreversible loss of rare alleles.
#' 
#' **It must not be read as a measure of *this programme's* selection intensity,
#' even though @meuwissen2020 offer exactly that reading for a locus under
#' directional selection.** They call $\delta p^2/[p_0(1-p_0)]$ "an approximation
#' to the squared total intensity ($i^2$) applied to the marker" (citing
#' @liu2010 for the underlying non-linearity), and where the only thing
#' moving frequencies is truncation selection on a trait, that reading is theirs
#' to make. But $F_{drift}$ is accumulated over **every** source of displacement a
#' scheme has -- selection, pure drift, and a diversity constraint that pushes
#' frequencies on its own -- and the three are not separable from the statistic
#' alone. @sec-era-step4 runs a crossing block with **no selection of any kind**
#' and $F_{drift}$ climbs across the cycles to a value the step reports, which
#' under an unconditional intensity reading would be a large intensity applied by
#' nothing; @sec-era-step2's `max_div` plan moves $F_{drift}$ by minimising
#' coancestry, not by selecting on any trait. Even where selection is the only
#' driver, the displacement is not a function of frequency alone: it depends on
#' the average effect of a gene substitution at that locus, $a + d\,(q - p)$
#' [@falconer1996, Ch. 7] -- classically written $\alpha$, which in this book is
#' the diversity-loss statistic instead (@sec-heterosis says the same) -- and on
#' the phenotypic standard deviation of the trait under selection, neither of
#' which appears anywhere in $F_{drift}$. So an intensity read off `F_drift` alone,
#' with no independent knowledge of what moved it, cannot be trusted, and this
#' chapter does not attempt one. What constraining `F_drift` does constrain is the
#' squared *displacement* of the genome from its base, whatever moved it.
#' 
#' A programme running six cycles of genomic selection with a `G_VR2`-type VanRaden
#' $\mathbf{G}$ and reporting $\Delta F \approx 1\%$ has reported
#' $\Delta F_{drift}$ on the training panel. Quantitative disease-resistance loci
#' not yet prioritised may have hitch-hiked to extreme frequencies alongside yield
#' QTL, and none of that appears in the reported metric.
#' 
#' ## The classical equivalence, and the covariance that destroys it
#' 
#' Under purely random drift, with $\mathrm{E}[\delta p_{t,k} \mid p_{0,k}] = 0$ for
#' every $p_{0,k} \in (0, 1)$, the two lenses agree **in expectation over drift
#' realisations at fixed $p_{0,k}$**, marker by marker, and not realisation by
#' realisation. Writing $H_{t,k} = H_{0,k} + 2\,\delta p_{t,k}(1 - 2p_{0,k}) - 2\,\delta p_{t,k}^2$,
#' the expectation removes the linear term, so
#' 
#' $$\frac{\mathrm{var}(p_{t,k})}{p_{0,k}(1-p_{0,k})}
#'   = \frac{\mathrm{E}[\delta p_{t,k}^2]}{p_{0,k}(1-p_{0,k})}
#'   = 1 - \frac{\mathrm{E}[H_{t,k}]}{H_{0,k}}
#'   \quad\Longrightarrow\quad \mathrm{E}[F_{drift}] = \mathrm{E}[F_{hom}]$$ {#eq-era-expect}
#' 
#' A single realisation departs from @eq-era-expect, and @sec-era-step4 reads the equality on
#' means over replicates.
#' 
#' The paper's central result, @eq-era-cov, quantifies the departure:
#' 
#' $$F_{hom} - F_{drift} = 2\,\mathrm{cov}\left(
#'   \frac{\delta p_{t,k}}{\sqrt{p_{0,k}(1-p_{0,k})}},\quad
#'   \frac{p_{0,k} - 1/2}{\sqrt{p_{0,k}(1-p_{0,k})}}\right)$$ {#eq-era-cov}
#' 
#' [@meuwissen2020, their Eq. 3], where $\delta p_{t,k} = p_{t,k} - p_{0,k}$ and
#' the covariance is taken over markers with divisor $m$ -- which is why
#' `freq_metrics()` computes it as `2 * mean(x * y)` and not with `cov()`. The two
#' differ for two independent reasons: `stats::cov()` divides by $m - 1$,
#' and $\overline{xy} = \mathrm{cov}_{N}(x, y) + \bar x\,\bar y$, so the product
#' term vanishes only if *one of the two means* is zero -- either will do, and
#' neither is zero here.
#' 
#' In words: **if the direction of frequency change is correlated with the starting
#' frequency, the two measures diverge.** The non-obvious part is that this
#' covariance is induced by the *diversity management itself*, not by directional
#' selection -- @meuwissen2020 demonstrate this by running the scheme with random
#' genomic estimated breeding values (GEBVs), and the divergence persists.
#' 
#' ### Verifying the identity
#' 
#' `freq_metrics()` returns all three quantities -- @eq-era-fhom, @eq-era-fdrift and
#' @eq-era-cov -- in one marker sweep. The identity
#' is asserted in `tests/testthat/test-lenses.R`; here it is on live data
#' (@tbl-era-identity, @tbl-era-identity-residual):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-identity
#| tbl-cap: "F_hom, F_drift and cov_diag of one random 60-hybrid selection (seed 31) against the frozen base, from a single `freq_metrics()` call. Dimensionless."
set.seed(31)
idx <- sample.int(ctx$N, 60)
fm <- freq_metrics(idx, ctx)
fmt(as.data.frame(t(fm[c("F_hom", "F_drift", "cov_diag")])), 6)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-identity-residual
#| tbl-cap: "The identity of @eq-era-cov on the selection of @tbl-era-identity, over the markers polymorphic in the base. F_hom_minus_F_drift and cov_diag: the two sides; residual: their difference; mean_x, mean_y: marker-wise means of the two standardised vectors of @eq-era-cov; two_times_R_cov: `2 * cov(x, y)` with the n - 1 divisor of `stats::cov()`. Dimensionless, six significant digits."
stopifnot(isTRUE(all.equal(fm[["cov_diag"]], fm[["F_hom"]] - fm[["F_drift"]])))
# The two standardised marker vectors of @eq-era-cov, on the markers polymorphic in
# the base, so `2 * mean(x * y)` can be put next to `2 * cov(x, y)`.
keep <- ctx$p0 > 1e-6 & ctx$p0 < 1 - 1e-6
sdv  <- sqrt(ctx$p0[keep] * (1 - ctx$p0[keep]))
x    <- (colMeans(ctx$X[idx, keep, drop = FALSE]) - ctx$p0[keep]) / sdv
y    <- (ctx$p0[keep] - 0.5) / sdv
stopifnot(isTRUE(all.equal(2 * mean(x * y), unname(fm[["cov_diag"]]))))
data.frame(value = formatC(c(
  F_hom_minus_F_drift = unname(fm[["F_hom"]] - fm[["F_drift"]]),
  cov_diag            = unname(fm[["cov_diag"]]),
  residual            = unname(fm[["cov_diag"]] - (fm[["F_hom"]] - fm[["F_drift"]])),
  mean_x              = mean(x),
  mean_y              = mean(y),
  two_times_R_cov     = 2 * stats::cov(x, y)), digits = 6, format = "g"))

#' 
#' Exact to machine precision, and the two `stopifnot()`s mean this page cannot
#' render if it stops being. The last three rows of @tbl-era-identity-residual are the point of the remark on the divisor
#' after @eq-era-cov: neither marker-wise mean is zero and the divisor differs (two effects of opposite
#' sign, the product of means the larger), so `2 * cov(x, y)` returns
#' `r sprintf("%.6f", 2 * stats::cov(x, y))` where the quantity @eq-era-cov defines is
#' `r sprintf("%.6f", fm[["cov_diag"]])`. And when the selection *is* the base,
#' both lenses must read zero (@tbl-era-base-zero):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-base-zero
#| tbl-cap: "F_hom, F_drift and cov_diag of the selection made of all N hybrids, which is the candidate set that defines the frozen base p0. All three are asserted below 1e-12 in absolute value; the table prints twelve decimals, so a value of order 1e-17 shows as 0. Dimensionless."
base0 <- freq_metrics(seq_len(ctx$N), ctx)[c("F_hom", "F_drift", "cov_diag")]
stopifnot(all(abs(base0) < 1e-12))
fmt(as.data.frame(t(base0)), 12)

#' 
#' ### Why each matrix generates a sign
#' 
#' @tbl-era-matrix-signs gives the sign of the covariance in @eq-era-cov that each
#' relationship matrix generates when it is the constraint, and the mechanism.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-matrix-signs
#| tbl-cap: "The sign of the bias is a property of the matrix, not of the data: sign of the covariance of @eq-era-cov generated by each matrix used as the optimiser's constraint. Mechanisms as set out by @meuwissen2020, their Discussion and Supplementary Information 1; the di/dp expression in the last row is theirs, after @liu2010."
#| echo: false
knitr::kable(data.frame(
  Matrix = c("G_VR2", "G_0.5", "G_VR1", "G_i(p)"),
  Covariance = c("positive", "negative", "positive, attenuated", "negative"),
  Mechanism = c(
    "the constraint penalises delta-p^2, so moving an allele to the *far* extreme costs more than to the near one; the optimiser pushes rare alleles to 0 and common ones to 1",
    "frequencies are measured as deviations from 0.5, so the optimiser buys 'diversity' by pushing everything to intermediate frequencies",
    "G_VR2 reweighted by 2p0(1-p0), giving more weight to already-intermediate loci and less room at the extremes",
    "uses accumulated intensity instead of delta-p^2; since di/dp = [p(1-p)]^-1/2, moves toward the extremes get more expensive"),
  check.names = FALSE))

#' 
#' ::: {.callout-warning}
#' ## Your MAF spectrum decides how bad this is
#' 
#' @meuwissen2020 state this as an expectation rather than as a measured
#' comparison: "the covariance generated is expected to be larger for WGS [whole-genome sequence] data
#' where allele frequencies are extreme with typical MAF close to 0, than for SNP
#' [single-nucleotide polymorphism] (chip) panels where allele frequencies are generally closer to 1/2" (their
#' second Conclusion bullet), having observed that the strength of the covariance
#' "depends on the distribution of $(p_0 - \tfrac12)$" (their Discussion). Their own
#' simulation used four panels, all random samples of the same WGS data (a SNP panel for best linear
#' unbiased prediction (SNP-BLUP), a neutral panel, a QTL panel and a second
#' management panel) -- none a SNP chip -- so the comparison across a WGS panel
#' and a chip panel is an inference from the algebra of @eq-era-cov and not a result of
#' their experiment either.
#' 
#' The algebra can be made a number, which is worth doing because it decides whether
#' `G_VR2` is usable. Apply one deterministic management rule -- move every frequency
#' 5% of the way toward 0.5, the caricature of a heterozygosity-maximising
#' constraint used again in @sec-era-step4 -- to a sequence-like panel whose folded
#' site-frequency spectrum has density proportional to $1/[p(1-p)]$, and then to
#' MAF-filtered subsets of the *same* draw (@tbl-era-maf-weight):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-maf-weight
#| tbl-cap: "One deterministic management rule, every frequency moved 5% of the way toward 0.5, applied to a simulated sequence-like panel (200000 sites, folded spectrum with density proportional to 1/[p(1-p)] on [0.001, 0.999], seed 21) and to MAF-filtered subsets of the same draw. maf_floor: smallest minor-allele frequency kept; markers: sites retained; kappa: the panel statistic, mean of (p0 - 0.5)^2/[p0(1-p0)]; F_hom, F_drift, cov_diag: the three lenses after one application of the rule. Dimensionless."
set.seed(21)
# Folded site-frequency spectrum with density proportional to 1/[p(1-p)] on
# [1e-3, 1 - 1e-3]: the logit of p is uniform. One draw, filtered four ways.
p_seq <- plogis(runif(2e5, qlogis(1e-3), qlogis(1 - 1e-3)))
maf_row <- function(floor, pull = 0.05) {
  p0 <- p_seq[pmin(p_seq, 1 - p_seq) >= floor]
  p1 <- p0 + pull * (0.5 - p0)                 # the rule, applied exactly
  s2 <- p0 * (1 - p0)
  c(maf_floor = floor, markers = length(p0),
    kappa = mean((p0 - 0.5)^2 / s2),           # the panel's own weight
    F_hom = 1 - mean(p1 * (1 - p1) / s2),
    F_drift = mean((p1 - p0)^2 / s2),
    cov_diag = 2 * mean((p0 - 0.5) * (p1 - p0) / s2))
}
mafw <- as.data.frame(t(sapply(c(0.001, 0.01, 0.05, 0.20), maf_row)))
# Under this rule all three lenses are multiples of one panel statistic, kappa.
stopifnot(isTRUE(all.equal(mafw$F_drift, 0.05^2 * mafw$kappa)),
          isTRUE(all.equal(mafw$cov_diag, -2 * 0.05 * mafw$kappa)))
keep0  <- ctx$p0 > 1e-6 & ctx$p0 < 1 - 1e-6        # as freq_metrics() drops them
kappa_book <- mean((ctx$p0[keep0] - 0.5)^2 / (ctx$p0[keep0] * (1 - ctx$p0[keep0])))
# kappa of the ancestral U(0.05, 0.95) draw of simulate_lines(), by quadrature.
kappa_anc <- stats::integrate(function(p) (p - 0.5)^2 / (p * (1 - p)) / 0.9,
                              0.05, 0.95)$value
fmt(mafw, 4)

#' 
#' Under a rule of this form $\delta p = c\,(0.5 - p_0)$ the algebra is exact:
#' $F_{drift} = c^2 \kappa$ and `cov_diag` $= -2c\kappa$ with
#' $\kappa = \overline{(p_0 - 0.5)^2 / [p_0(1-p_0)]}$, the panel statistic the
#' `stopifnot()` of @tbl-era-maf-weight verifies. Everything about the panel enters through $\kappa$, and
#' $\kappa$ is `r fmt(mafw$kappa[1] / mafw$kappa[3], 1)` times larger at a MAF floor of 0.001
#' than at 0.05 on the same draw: `cov_diag` moves from
#' `r fmt(mafw$cov_diag[1], 3)` to `r fmt(mafw$cov_diag[3], 3)` for the same 5%
#' pull. For reference, this book's own hybrid panel has $\kappa =$ `r fmt(kappa_book, 2)`
#' over the `r sum(keep0)` markers polymorphic in the base, which sits at the
#' chip-like end of that table -- the ancestral $U(0.05, 0.95)$ draw of `simulate_lines()` alone
#' gives $\kappa =$ `r fmt(kappa_anc, 2)`, about half of it, and the rest comes from
#' the Balding-Nichols divergence [@balding1995] at $F_{BN}$ = `r book_cfg$fst` and the finite
#' sample of lines per pool (not decomposed further here); none of it is biological.
#' 
#' **Translated to plants, as a stated expectation and not as a measurement on real
#' germplasm:** genotyping-by-sequencing (GBS) or skim-seq retaining the full spectrum puts a programme at the
#' high-$\kappa$ end; a 20-50k chip filtered to MAF > 0.05 puts it at the low-$\kappa$ end. The
#' rule of @tbl-era-maf-weight is a caricature, not an optimiser, so the *ratio* between panels is
#' the transferable part and the absolute values are not.
#' :::
#' 
#' ## The other matrices, briefly
#' 
#' **`F_IBD` via `G_LA`.** Instead of assuming a 50/50 transmission probability for
#' each parental allele (as the pedigree matrix $\mathbf{A}$ does), linkage
#' analysis over the markers infers which parental haplotype was actually
#' transmitted along the chromosome. It requires pedigree **and** markers. It
#' measures IBD relative to a base explicitly defined as unrelated and
#' non-inbred, so frequency change is determined by the base population rather
#' than by linkage disequilibrium generated during selection -- and the
#' problematic covariance disappears. It was the **only scheme tested that met
#' both the $\Delta F_{hom}$ and $\Delta F_{drift}$ targets**, on the managed panel
#' and at unmonitored neutral loci. On gain it was not the highest in absolute
#' terms; what @meuwissen2020 report is that at the *same* averaged inbreeding --
#' interpolating each scheme's gain to the mean of $F_{hom}$ and $F_{drift}$ --
#' `G_LA` beat $\mathbf{A}$ in 65 of 100 replicates and `G_ROH` in 62 of 100
#' (their Genetic Gain section).
#' 
#' For a hybrid programme this is the point of greatest friction, and also the one
#' where the news is best. In biparental populations and backcross families
#' `G_LA` is natural and cheap -- phase is known and the number of meioses since
#' the base is small. In a maize recurrent-selection population with a complete
#' recycling pedigree -- which a programme that records the F1 parents of every DH
#' line has -- it is feasible. In a germplasm panel *without*
#' pedigree it is inapplicable, and the honest alternative is segment-based IBD.
#' 
#' **`F_ROH`.** A run of homozygosity is an uninterrupted stretch of homozygous
#' markers; the logic is that many consecutive markers are unlikely to be IBS by
#' chance, so the stretch is probably IBD. The fundamental ambiguity is that
#' `F_ROH` is IBD when runs are **long** (recent inbreeding) and homozygosity when
#' they are **short** (ancient inbreeding, accumulated IBS). The minimum-length
#' threshold is therefore a knob that selects the *age* of inbreeding you are
#' measuring, and there is no well-defined reference base.
#' 
#' Empirically, `G_ROH` behaved more like `G_0.5` than like an IBD measure. It also
#' is **not guaranteed positive semi-definite** -- its elements are computed
#' pairwise -- and required substantial diagonal additions for inversion, which
#' made it diagonally dominant and artificially inflated the number of parents
#' selected.
#' 
#' In an inbred parent line the entire genome is one ROH and $F_{ROH} \approx 1$:
#' the metric saturates for exactly the reason assumption A2 makes every
#' individual-level coefficient useless. Applied instead to the *hybrids*, or to
#' the segregating crossing block from which DH lines are induced, it is useful for
#' diagnosing erosion of an elite pool. For *management* inside an optimiser, check
#' positive definiteness carefully -- @sec-era-step7 shows the check.
#' 
#' ### Side by side
#' 
#' @tbl-era-side-by-side summarises how each of the seven matrices behaved in the
#' optimiser of @meuwissen2020.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-side-by-side
#| tbl-cap: "Seven matrices in the same optimiser [@meuwissen2020, their Tables 2 and 3, Figure 5 and Discussion]. The Behaviour column is qualitative and no number from either panel is transcribed in this table; where a rate is invoked (@tbl-era-reference-results), it is always the *unmonitored neutral* panel N. The one exception is G_VR2's 'only on the managed panel', a paraphrase of their Discussion that reports a Panel M outcome without a Panel M number appearing anywhere in this chapter. Class is the lens the matrix is *computed* from, which is why G_ROH sits with homozygosity -- the Hybrid row of @tbl-era-lenses is the same matrix labelled by its intended *interpretation*."
#| echo: false
knitr::kable(data.frame(
  Matrix = c("A", "G_VR2", "G_VR1", "G_0.5", "G_i(p)", "G_LA", "G_ROH"),
  Class = c("IBD (expectation)", "drift", "drift", "homozygosity", "drift",
            "IBD", "homozygosity, read as IBD"),
  `Behaviour in the optimiser` = c(
    "high gain, but exceeded both rate targets, the drift one by more, by not accounting for within-family linkage disequilibrium",
    "meets the drift target *only on the managed panel*; F_hom runs away",
    "reweighted version; smaller bias, smaller gain",
    "misses the drift target by the widest margin of the nine schemes they ran; loses genetic variance early",
    "inverts the sign of the bias; constraint only indirectly tied to F",
    "the only one meeting both targets; highest gain at equal averaged inbreeding",
    "high gain, uncontrolled drift, numerical problems"),
  check.names = FALSE))

#' 
#' ## Reference results
#' 
#' Target $\Delta F = 0.005$ per generation ($N_e = 100$). Values at the
#' **unmonitored neutral loci** (their Panel N), generation 20, as reported by
#' @meuwissen2020. @tbl-era-reference-results transcribes four columns and derives
#' one:
#' 
#' - `dF_hom`, `dF_drift` and `gap` are the three Panel N columns of their Table 2.
#'   `gap` is the *level* $F_{hom} - F_{drift}$ reached in generation 20, not a
#'   rate and not a difference of the two rate columns; it is `cov_diag` of @eq-era-cov
#'   accumulated over the 20 generations. Their reported standard errors are
#'   $< 2.5 \times 10^{-5}$ on the rates and $< 2.2 \times 10^{-4}$ on `gap`.
#' - `gain` is their Table 3: cumulative genetic gain after 20 generations,
#'   expressed in units of the **initial genetic standard deviation**, standard
#'   errors $\le 0.004$.
#' - `gain_per_dF` is computed here, not transcribed, and is **not** the device
#'   @meuwissen2020 use: their own interpolation (Genetic Gain section, their
#'   Figure 5) compares gains at a common generation-20 *level* of averaged
#'   inbreeding, $(F_{hom} + F_{drift})/2$ from their Table 3 -- a stock -- not at
#'   a common mean of the two *rate* columns used here. `gain_per_dF` is offered
#'   only as a same-chapter summary of @tbl-era-reference-results, and reading 1
#'   of this list states explicitly which ordering it does and does not support.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-reference-results
#| tbl-cap: "Eight schemes of @meuwissen2020 at the unmonitored neutral loci (Panel N), generation 20. dF_hom and dF_drift: rates of inbreeding per generation on the two lenses; gap: level of F_hom - F_drift reached in generation 20; gain: cumulative genetic gain after 20 generations, in initial genetic standard deviations (their Tables 2 and 3). gain_per_dF: gain divided by the mean of the two rate columns, derived in this chunk. Both rate targets are 0.005 per generation; only G_LA meets both."
#| echo: false
ref_res <- data.frame(
  Scheme = c("G_VR2(M,M)", "G_VR2(M,D)", "G_VR1(M,M)", "G_i(p)(M,M)",
             "G_0.5(M,M)", "G_ROH(M,M)", "G_LA(M,M)", "A(M,~)"),
  Class = c("drift", "drift", "drift", "drift", "homozygosity",
            "homozygosity", "IBD", "IBD"),
  dF_hom = c(0.0103, 0.0101, 0.0080, 0.0065, 0.0073, 0.0054, 0.0043, 0.0070),
  dF_drift = c(0.0068, 0.0068, 0.0069, 0.0077, 0.0176, 0.0088, 0.0049, 0.0084),
  gap = c(0.054, 0.050, 0.021, -0.031, -0.170, -0.070, -0.010, -0.021),
  gain = c(7.124, 7.107, 6.680, 7.111, 6.734, 9.099, 7.188, 9.890),
  check.names = FALSE)
ref_res$gain_per_dF <- round(ref_res$gain /
                               ((ref_res$dF_hom + ref_res$dF_drift) / 2))
# The qualitative claims the previous table makes about a rate: G_0.5 is the
# scheme furthest from the 0.005 drift target of the eight transcribed here (the
# ninth they ran, G_VR2(~,M) with random GEBVs, has dF_drift = 0.0059 in their
# Table 2, Panel N, below G_0.5's), A exceeds both targets and the drift one by more,
# and G_LA is the only scheme within both.
stopifnot(ref_res$Scheme[which.max(ref_res$dF_drift)] == "G_0.5(M,M)",
          0.0059 < max(ref_res$dF_drift))
a_row  <- ref_res$Scheme == "A(M,~)"
la_row <- ref_res$Scheme == "G_LA(M,M)"
stopifnot(ref_res$dF_drift[a_row] > ref_res$dF_hom[a_row],
          ref_res$dF_hom[a_row] > 0.005,
          ref_res$Scheme[ref_res$dF_hom <= 0.005 & ref_res$dF_drift <= 0.005] == "G_LA(M,M)")
knitr::kable(ref_res)

#' 
#' Four readings:
#' 
#' 1. **No IBS scheme met both targets; the IBD scheme `G_LA` met both**, the
#'    targets being ceilings [@meuwissen2020, Conclusion]. On Panel N its
#'    `dF_drift` is `r fmt(100 * (1 - ref_res$dF_drift[la_row] / 0.005), 0)`% under
#'    0.005 (their Table 2 gives the same 0.0049 for Panel M, not transcribed here,
#'    and their text states "within 2% of the target for both Panels M and N")
#'    and its `dF_hom` `r fmt(100 * (1 - ref_res$dF_hom[la_row] / 0.005), 0)`% under
#'    it (`r ref_res$dF_hom[la_row]` against 0.005). It also has
#'    the largest `gain_per_dF`, `r max(ref_res$gain_per_dF)` against
#'    `r ref_res$gain_per_dF[ref_res$Scheme == "A(M,~)"]` for $\mathbf{A}$ and
#'    `r ref_res$gain_per_dF[ref_res$Scheme == "G_ROH(M,M)"]` for `G_ROH` -- but
#'    that ordering is not robust to the denominator: against `dF_hom` alone
#'    `G_ROH` is marginally ahead
#'    (`r round(ref_res$gain[ref_res$Scheme == "G_ROH(M,M)"] / ref_res$dF_hom[ref_res$Scheme == "G_ROH(M,M)"])`
#'    against
#'    `r round(ref_res$gain[ref_res$Scheme == "G_LA(M,M)"] / ref_res$dF_hom[ref_res$Scheme == "G_LA(M,M)"])`).
#'    The claim that survives is the replicate-level one in reading 4, not a ratio
#'    of table means.
#' 2. Pedigree $\mathbf{A}$ gave the highest absolute gain but overshot the 0.005
#'    target by `r fmt(100 * (ref_res$dF_hom[a_row] / 0.005 - 1), 0)`% on `dF_hom`
#'    and by `r fmt(100 * (ref_res$dF_drift[a_row] / 0.005 - 1), 0)`% on `dF_drift`
#'    (Panel N; their Results text says 40% for both panels, while their Table 2,
#'    Panel N, gives the two percentages of this item, which are not both 40%) -- neutral loci
#'    hitch-hiking with QTL through within-family linkage disequilibrium, which the
#'    pedigree expectation of IBD cannot capture.
#' 3. Using a separate panel for management instead of the GEBV panel changed gain
#'    by `r fmt(100 * abs(1 - ref_res$gain[ref_res$Scheme == "G_VR2(M,D)"] / ref_res$gain[ref_res$Scheme == "G_VR2(M,M)"]), 2)`%
#'    (`G_VR2(M,D)` against `G_VR2(M,M)`). Not worth the complexity as a *gain* measure; it is
#'    still worth it as an *audit* measure, which is a different use and is the
#'    subject of @sec-era-step5.
#' 4. At equal mean inbreeding, `G_LA` beat $\mathbf{A}$ in 65 of 100 replicates
#'    and `G_ROH` in 62 of 100.
#' 
#' Those are animal-breeding numbers under the assumptions of
#' @sec-era-transposition, and none of them is reproduced here. What follows is.
#' 
#' ## The monitoring protocol {#sec-era-protocol}
#' 
#' Seven steps, in the order a cycle report is assembled. Each one names the
#' function to call, the quantity to check, and what a failure looks like.
#' 
#' ### Step 1 -- Freeze $p_0$ at the founding cycle {#sec-era-step1}
#' 
#' Both lenses are ratios to a base, so the base is the first thing a cycle report
#' has to pin down. In this book it is `ctx$p0`, the allele
#' frequencies of the candidate set, computed in `build_ctx()` at cycle 0 and overwritten, with `ctx$maf_pop`, by the stored
#' cycle-0 values at every later cycle (`run_cycles()` does this in `cycle_ctx()`; see the Call of this step).
#' 
#' At the hybrid level the base is not a free choice: on the full factorial it is
#' the average of the two pool bases, exactly (@tbl-era-p0-identity).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-p0-identity
#| tbl-cap: "Largest marker-wise absolute difference between the hybrid-level base (column means of the hybrid set) and the average of the two pool bases (p_A + p_B)/2, in allele-frequency units, for four hybrid sets: the full factorial of the teaching scale (A8), a complete factorial with unequal pool sizes, a balanced incomplete factorial with every line in the same number of hybrids (sizes in the text of @sec-era-step1) and the 60-hybrid truncation selection. The first three are asserted equal to zero to numerical tolerance."
stopifnot(isTRUE(all.equal(ctx$p0, as.vector((P0["A", ] + P0["B", ]) / 2))))
# Unequal pool sizes, still a complete factorial: each pool-A line appears in
# n_pool_B hybrids and each pool-B line in n_pool_A, so the internal weight
# stays uniform within each pool and the identity is untouched.
cfg_u <- utils::modifyList(book_cfg, list(n_pool_A = 10, n_pool_B = 40))
ctx_u <- simulate_data(cfg_u)
Pu    <- pool_freqs(simulate_lines(cfg_u) / 2,
                    rep(c("A", "B"), c(cfg_u$n_pool_A, cfg_u$n_pool_B)))
# A balanced INCOMPLETE factorial -- not the full n_A*n_B hybrids, but each
# line still used equally often within its own pool (a cyclic 1-to-3 design,
# the shape of a real NCII): the identity does not need completeness.
k <- 3
idx_bal <- unlist(lapply(seq_len(book_cfg$n_pool_A), function(a) {
  bpart <- ((a - 1 + 0:(k - 1)) %% book_cfg$n_pool_B) + 1
  which(ctx$ped$a == a & ctx$ped$b %in% (bpart + book_cfg$n_pool_A))
}))
p_bal <- colMeans(ctx$X[idx_bal, , drop = FALSE])
# "every line used exactly k times": the balance the identity needs
stopifnot(all(table(c(ctx$ped$a[idx_bal], ctx$ped$b[idx_bal])) == k))
# An UNbalanced candidate set with concentrated line usage: it is not.
p_sub <- colMeans(ctx$X[sel_truncation(ctx, 60), , drop = FALSE])
stopifnot(isTRUE(all.equal(ctx_u$p0, as.vector((Pu["A", ] + Pu["B", ]) / 2))),
          isTRUE(all.equal(p_bal, as.vector((P0["A", ] + P0["B", ]) / 2))))
data.frame(max_abs_deviation = formatC(c(
  complete_balanced      = max(abs(ctx$p0 - (P0["A", ] + P0["B", ]) / 2)),
  complete_unequal_pools = max(abs(ctx_u$p0 - (Pu["A", ] + Pu["B", ]) / 2)),
  incomplete_balanced    = max(abs(p_bal - (P0["A", ] + P0["B", ]) / 2)),
  truncation_subset      = max(abs(p_sub - (P0["A", ] + P0["B", ]) / 2))), digits = 3, format = "g"))

#' 
#' Each pool-A line appears in `r book_cfg$n_pool_B` hybrids and each pool-B line
#' in `r book_cfg$n_pool_A`, so a column mean over the factorial is
#' $(p_A + p_B)/2$ with no weighting left over. Two consequences a breeder should
#' read off this identity. First, freezing $p_0$ at the hybrid level freezes both
#' pool bases *jointly*, so the hybrid-level lenses cannot attribute erosion to one
#' pool -- that is @sec-era-step6's job. Second -- and this is the part that is
#' easy to state wrongly -- what the identity requires is **uniform line usage
#' within each pool**, not completeness of the factorial as such. With
#' `r cfg_u$n_pool_A` lines in one pool against `r cfg_u$n_pool_B` in the other,
#' still complete, the identity holds to
#' `r fmt_sci(max(abs(ctx_u$p0 - (Pu["A", ] + Pu["B", ]) / 2)))`. It holds
#' just as exactly (`r fmt_sci(max(abs(p_bal - (P0["A", ] + P0["B", ]) / 2)))`)
#' on a **balanced but incomplete** factorial -- `r length(idx_bal)` of the
#' `r book_cfg$n_pool_A * book_cfg$n_pool_B` possible hybrids, each line used
#' exactly `r k` times, the shape of a real North Carolina Design II (NCII) -- because each pool's
#' lines are still used equally often *within* that pool. What re-weights the two
#' pools inside the base is unequal **line usage**, which a balanced partial
#' factorial does not have and a selected subset typically does: the column means
#' of the 60-hybrid truncation set depart from $(p_A + p_B)/2$ by up to
#' `r fmt(max(abs(p_sub - (P0["A", ] + P0["B", ]) / 2)), 3)` on a single marker,
#' because truncation concentrates hybrids on a few high-value lines in each pool.
#' A base computed on a set with unequal line usage is therefore a different
#' base -- which is the failure mode of the `truncation_subset` row of @tbl-era-p0-identity, and not a property of the design
#' being a factorial or not.
#' 
#' Now the failure mode. `build_ctx()` recomputes `p0 <- colMeans(X)` on every
#' call, so rebuilding the context from the *selected* hybrids each cycle -- which
#' is what re-running a `G`-construction function per cycle amounts to -- re-anchors
#' the base on the population you were about to measure (@tbl-era-rebase):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-rebase
#| tbl-cap: "F_hom, F_drift and cov_diag of the 60-hybrid max-diversity greedy selection (`w = 0`) scored against the frozen base `ctx$p0` (frozen_base) and against a base recomputed from the selected hybrids themselves (rebased). Dimensionless."
i_md   <- sel_greedy(ctx, 60, w = 0)
Xs     <- ctx$X[i_md, , drop = FALSE]
rebase <- build_ctx(X = Xs, f = molecular_coancestry(Xs), G = NULL,
                    traits = ctx$traits[i_md, , drop = FALSE],
                    ped = ctx$ped[i_md, ], n_lines = ctx$n_lines,
                    pool = ctx$pool, fL = ctx$fL, cfg = NULL)
rb <- rbind(frozen_base = freq_metrics(i_md, ctx)[c("F_hom", "F_drift", "cov_diag")],
            rebased     = freq_metrics(seq_along(i_md), rebase)[c("F_hom", "F_drift", "cov_diag")])
stopifnot(all(abs(rb["rebased", ]) < 1e-12))
fmt(rb, 6)

#' 
#' Not attenuated -- **identically zero, both lenses**. That zero follows from the
#' definition (the base is recomputed from the selection, so the selection cannot
#' differ from it) and the chunk asserts it; it is not an empirical finding. A rebased
#' report is not a conservative report or a noisy one; it is a report that cannot
#' detect erosion at all, and it will look clean for as many cycles as you run it.
#' 
#' The check has to be on the base itself, and it has to be the right check. If the
#' base is stored per cycle, comparing each cycle's vector with cycle 0's catches
#' the failure; collapsing the whole history into a `range()` does not, because
#' `range()` discards the cycle dimension and returns the marker-wise spread of
#' $p_0$, the same number whether the base moved or not -- here
#' `r fmt(diff(range(ctx$p0)), 2)`, the whole unit interval, because
#' `r sum(ctx$p0 <= 1e-6 | ctx$p0 >= 1 - 1e-6)` of the `r ctx$m` markers are fixed
#' in the candidate set (@tbl-era-p0-frozen-check):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-p0-frozen-check
#| tbl-cap: "Three checks on a stored three-cycle history of the base: every cycle carrying cycle 0's p0 (frozen), and the last cycle carrying the rebased p0 of @tbl-era-rebase (rebased). all_identical_to_cycle0: every stored vector identical to cycle 0's; max_abs_deviation: largest marker-wise absolute difference from cycle 0, in allele-frequency units; collapsed_range: range of the flattened history."
chk <- function(h) {
  data.frame(
    all_identical_to_cycle0 = all(vapply(h, identical, logical(1), h[[1]])),
    max_abs_deviation       = max(vapply(h, function(p) max(abs(p - h[[1]])), 0)),
    collapsed_range         = diff(range(unlist(h))))
}
fmt(rbind(frozen  = chk(list(ctx$p0, ctx$p0, ctx$p0)),
          rebased = chk(list(ctx$p0, ctx$p0, rebase$p0))), 4)

#' 
#' The first two columns separate the two histories; the third is the same number
#' in both rows, which is the whole point.
#' 
#' **Call.** `build_ctx()` once at cycle 0 and store `p0 <- colMeans(X)` from it.
#' `build_ctx()` has no `p0` argument and recomputes `colMeans(X)` on every call, so
#' at each later cycle build the context and then overwrite both `ctx$p0 <- p0` and
#' `ctx$maf_pop <- pmin(p0, 1 - p0)` (`freq_metrics()` reads `maf_pop` as well as
#' `p0`). `run_cycles()` does exactly this in its internal `cycle_ctx()`.
#' 
#' **Check.** `identical(ctx$p0, p0_cycle0)` at every cycle -- one `TRUE`, with no
#' tolerance. With a stored history,
#' `max(vapply(p0_history, function(p) max(abs(p - p0_history[[1]])), 0))`, which
#' must be exactly 0. Never a `range()` over the flattened history.
#' 
#' **Warning sign.** $F_{drift}$ near zero in a cycle where line usage was visibly
#' concentrated, or an $F_{drift}$ series that does not accumulate across cycles.
#' 
#' **Threshold.** There is none to tune: the correct value of the base drift is
#' exactly zero.
#' 
#' ### Step 2 -- Compute both lenses in one marker sweep {#sec-era-step2}
#' 
#' `freq_metrics()` is the single sweep: it computes $H_e$, `alleles_lost`,
#' $F_{hom}$, $F_{drift}$, `cov_diag`, `cor_dp_p0` and `rare_retained` from one
#' `colMeans(X[idx, ])`. Anything else needing the selected frequencies belongs
#' inside it, not in a second function with its own sweep.
#' 
#' The pure max-diversity greedy is the `G_0.5` scheme in miniature: it constrains
#' molecular coancestry and nothing else. Its signature has to be read against a
#' **resampled** baseline rather than against one random draw, for the reason the
#' Result of this step makes explicit. The baseline is the package's own
#' `null_distribution()` (built in @sec-era-fhom, `r nrow(null60$full)` resampled
#' subsets of the same size), and the z-scores
#' come from `discriminatory_power()`, so the comparison is the same machinery
#' every scenario in @sec-case-study is reported through (@tbl-era-signature, @tbl-era-signature-z):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-signature
#| tbl-cap: "Both lenses and their covariance for the four 60-hybrid selections of @tbl-era-hom-two-levels: mean (null_mean) and standard deviation (null_sd) over the random-subset null of @tbl-era-hom-two-levels-null, then each selection's value. He: merged-pool gene diversity; rare_retained: share of the markers rare in the candidate set that still segregate in the selection (`freq_metrics()`). Dimensionless."
# `sels` and the random-subset null `null60` are built in @sec-era-fhom.
cols   <- c("He", "F_hom", "F_drift", "cov_diag", "rare_retained")
panel  <- t(sapply(sels, freq_metrics, ctx = ctx))[, cols]
fmt(rbind(null_mean = colMeans(null60$full[, cols]),
          null_sd   = apply(null60$full[, cols], 2, stats::sd),
          panel), 4)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-signature-z
#| tbl-cap: "z-scores of the selections of @tbl-era-signature against the same random-subset null, from `discriminatory_power()`, in null standard deviations."
z <- discriminatory_power(evaluate(sels, ctx, null60$gd_ref), null60)[, cols]
fmt(as.data.frame(z), 2)

#' 
## -----------------------------------------------------------------------------
#| label: era-maxdiv-pull
# The linear pull toward 0.5 that a selection implies: slope, through the origin,
# of (p_selected - p0) on (0.5 - p0) over the markers polymorphic in the base.
# Compare with the pull of 0.05 stipulated in pool_traj() of Step 4.
kp <- ctx$p0 > 1e-6 & ctx$p0 < 1 - 1e-6
pull_of <- function(i) {
  x <- 0.5 - ctx$p0[kp]
  y <- colMeans(ctx$X[i, kp, drop = FALSE]) - ctx$p0[kp]
  sum(x * y) / sum(x^2)
}
pull_md  <- pull_of(sels[["max_div"]])
pull_rnd <- pull_of(sels[["random"]])

#' 
#' Result. The max-diversity plan drives $F_{hom}$ negative,
#' `r fmt(panel["max_div", "F_hom"], 4)`, which is
#' `r fmt(abs(z["max_div", "F_hom"]), 1)` s.d. below a null mean of
#' `r fmt(mean(null60$full[, "F_hom"]), 4)`: the selection is more heterozygous on
#' the monitored panel than the frozen base. Its `cov_diag` is
#' `r fmt(panel["max_div", "cov_diag"], 4)`, `r fmt(abs(z["max_div", "cov_diag"]), 1)`
#' s.d. below a null centred on
#' `r sprintf("%.4f", mean(null60$full[, "cov_diag"]))`. Its $F_{drift}$, however,
#' is `r fmt(panel["max_div", "F_drift"], 4)` against a null mean of
#' `r fmt(mean(null60$full[, "F_drift"]), 4)`: a z of
#' `r fmt(z["max_div", "F_drift"], 2)`, and
#' `r fmt(100 * mean(null60$full[, "F_drift"] > panel["max_div", "F_drift"]), 0)`%
#' of the `r nrow(null60$full)` resampled subsets pay **more** drift than it does. Truncation is the
#' row with the drift bill: $F_{drift}$ = `r fmt(panel["truncation", "F_drift"], 4)`,
#' z = `r fmt(z["truncation", "F_drift"], 1)`.
#' 
#' This is where one draw would have misled. The `random` row is a single subset,
#' and its $F_{drift}$ sits `r fmt(abs(z["random", "F_drift"]), 1)` s.d. below the
#' resampled mean -- *further* below it than `max_div` is -- so a two-row
#' `random`-versus-`max_div` comparison reports max-diversity as paying more drift
#' than random, which the `r nrow(null60$full)`-subset null says it does not. The failure is not the
#' metric, it is the baseline: with a null s.d. of
#' `r sprintf("%.4f", sd(null60$full[, "F_drift"]))` on a quantity whose value is
#' `r fmt(panel["max_div", "F_drift"], 4)`, no single draw can serve as a control.
#' 
## -----------------------------------------------------------------------------
#| label: era-full-panel-20
# The max-diversity plan optimised and read on ALL markers, over the same twenty
# founder draws (data seeds 1 to 20) and the same random-subset null (300 subsets
# of 60 hybrids, set.seed(7) per draw) that tbl-era-audit-null uses on half panels.
full_run <- function(cx, B = 300, seed = 7) {
  d_i <- sel_greedy(cx, 60, w = 0)
  set.seed(seed)
  rnd <- t(vapply(seq_len(B), function(b)
    freq_metrics(sample.int(cx$N, 60), cx)[c("F_hom", "F_drift")], numeric(2)))
  dm <- freq_metrics(d_i, cx)
  c(z_full_hom   = (dm[["F_hom"]]   - mean(rnd[, 1])) / stats::sd(rnd[, 1]),
    z_full_drift = (dm[["F_drift"]] - mean(rnd[, 2])) / stats::sd(rnd[, 2]))
}
full20 <- t(vapply(1:20, function(s)
  full_run(simulate_data(utils::modifyList(book_cfg, list(seed = s)))), numeric(2)))

#' 
#' Over twenty founder draws (data seeds 1 to 20; `era-full-panel-20`), the
#' max-diversity plan read on the full panel has an $F_{hom}$ z between
#' `r fmt(min(full20[, "z_full_hom"]), 1)` and `r fmt(max(full20[, "z_full_hom"]), 1)`
#' and an $F_{drift}$ z between `r fmt(min(full20[, "z_full_drift"]), 1)` and
#' `r fmt(max(full20[, "z_full_drift"]), 1)`, above 0 on
#' `r sum(full20[, "z_full_drift"] > 0)` of 20 and above 2 on
#' `r sum(full20[, "z_full_drift"] > 2)` of 20, so the absence of a drift excess is
#' not specific to the `ctx` draw of @tbl-era-signature-z.
#' 
#' Interpretation, and what it does not license. At this scale, on a single
#' selection from a fixed candidate set, **minimising** molecular coancestry (the
#' `max_div` plan, `w = 0`, which maximises gene diversity `GD = 1 - theta`) buys a
#' measurable divergence between the two lenses -- the negative covariance that the
#' `G_0.5` row of @tbl-era-matrix-signs predicts -- and **no** measurable drift
#' excess over random sampling *when the plan is optimised and read on the same,
#' full marker panel*. The same plan optimised on half of the markers does show a
#' drift excess against random subsets on both halves (@sec-era-step5), which this
#' chapter does not explain; the statement here is not a general one about
#' minimising coancestry. The drift excess @meuwissen2020 report for `G_0.5`
#' ($\Delta F_{drift} =$ `r ref_res$dF_drift[ref_res$Scheme == "G_0.5(M,M)"]` against a 0.005 target) is a 20-generation
#' *cumulative* result under recurrent optimal contributions, where each cycle's
#' frequency change compounds on the last; one subset drawn once from one candidate
#' set is not that experiment. Nor is the multi-cycle arm of @sec-era-step4: it
#' stipulates a pull of 0.05 toward 0.5 and applies no selection, whereas the pull
#' this plan implies (the slope of $p_t - p_0$ on $0.5 - p_0$, through the origin,
#' over the markers polymorphic in the base) is `r fmt(pull_md, 3)`, against
#' `r fmt(pull_rnd, 3)` for the random draw, about `r fmt(0.05 / pull_md, 0)` times
#' smaller than the stipulated 0.05. The direction of what that arm shows is algebra
#' (@eq-era-cov); its size is not transferable to this plan. The book's selections
#' run across cycles are those of `run_cycles()` in @sec-cycles, which reports both
#' lenses there. What survives at one cycle is the
#' covariance, and a report carrying only $F_{hom}$ would not show it.
#' 
#' One thing @tbl-era-signature quietly says about the *weight* rather than the metric:
#' 
## -----------------------------------------------------------------------------
#| label: era-w1-equals-truncation
# The balanced greedy (w = 1) and truncation return the same 60 hybrids.
stopifnot(identical(sort(sel_greedy(ctx, 60, w = 1)), sort(sel_truncation(ctx, 60))))

#' 
#' At this scale `w = 1` is not a compromise between index and coancestry -- it
#' returns the truncation set exactly (asserted in the chunk `era-w1-equals-truncation`, on data seed 1). How far above
#' the crossover it sits is measured, not inferred from the spread of the two
#' quantities: the greedy step compares, between candidates, the difference in the
#' index with the difference in the new subset coancestry $\theta$, and that
#' comparison depends on the candidate set and the subset size.
#' @tbl-era-w-overlap gives the number of the 60 hybrids that `sel_greedy()` shares
#' with truncation as `w` increases on a half-decade grid:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-w-overlap
#| tbl-cap: "Overlap of the max-index-plus-diversity greedy `sel_greedy(ctx, 60, w)` with truncation on the index (60 hybrids, data seed 1) on a half-decade grid of the weight w, from 1e-5 to 1. overlap: number of hybrids in both selections, of 60. Dimensionless."
w_grid <- 10^seq(-5, 0, by = 0.5)
tr60 <- sel_truncation(ctx, 60)
w_overlap <- vapply(w_grid, function(w)
  length(intersect(sel_greedy(ctx, 60, w = w), tr60)), 0L)
w_cross <- w_grid[min(which(w_overlap == 60L))]
# Every grid weight from the first full overlap upward reproduces truncation.
stopifnot(all(w_overlap[w_grid >= w_cross] == 60L), w_cross < 1)
data.frame(w = formatC(w_grid, digits = 3, format = "g"), overlap = w_overlap)

#' 
#' Result. On this grid the first weight at which the greedy returns the truncation
#' set is `w` = `r fmt(w_cross, 3)` (overlap `r w_overlap[which(w_grid == w_cross) - 1]`
#' of 60 at the grid point below it, `r fmt(w_grid[which(w_grid == w_cross) - 1], 3)`), and
#' every larger grid weight returns it, so `w = 1` is about
#' `r fmt(1 / w_cross, 0)` times the first full-overlap weight. Interpretation: a linear
#' weight has to be calibrated to a crossover that belongs to this candidate set and
#' this subset size, which is why `sel_greedy_budget()` sweeps a *logarithmic* grid
#' of `w` instead of trusting any single value. What limits the statement is one
#' candidate set (data seed 1), one subset size and a half-decade grid, so the
#' crossover is bracketed to a factor of about three, not located.
#' 
#' **Call.** `freq_metrics(idx, ctx)` per cycle; `metrics_cheap()` if you also need
#' the coancestry block, `metrics_full()` post-hoc for the expensive ones.
#' 
#' **Check.** Both lenses present in the report, side by side, with the sign of
#' $F_{hom}$ preserved (never take an absolute value or clamp at zero).
#' 
#' **Warning sign.** A single "inbreeding" column in the cycle report. If you
#' cannot tell which lens it is, it is the one your constraint used, and the other
#' one is unmeasured.
#' 
#' **Threshold.** Not the $\Delta F$ target. Both columns here are *stocks*
#' accumulated against the frozen base, and a stock cannot be compared with a rate
#' -- @sec-era-step4 opens on exactly that point. Within one cycle the reference is
#' the resampled null of @tbl-era-signature, i.e. the z-scores of @tbl-era-signature-z, read on **both**
#' lenses separately and never on their average. The comparison with the
#' programme's $\Delta F$ budget requires a trajectory and happens only through the
#' regression of @sec-era-step4.
#' 
#' ### Step 3 -- Report the covariance, not just the two lenses {#sec-era-step3}
#' 
#' `cov_diag` is the gap between the two lenses, and by @eq-era-cov it is not an
#' approximation of the gap -- it *is* the gap, which the `stopifnot()` of @tbl-era-identity-residual
#' enforces on every render. The operational point is that `cov_diag` is the only
#' column that tells you *why* the two lenses disagree, and its sign identifies the
#' mechanism from @tbl-era-matrix-signs: negative means the management pushed
#' frequencies toward 0.5, positive means it pushed them to the extremes.
#' 
#' **Call.** `freq_metrics(idx, ctx)[["cov_diag"]]`, already computed by step 2 at
#' no extra cost; `cor_dp_p0` from the same call is the scale-free version.
#' 
#' **Check.** `cov_diag == F_hom - F_drift` to machine precision. If it does not,
#' the base and the frequencies were computed on different marker sets.
#' 
#' **Warning sign.** $|$`cov_diag`$|$ of the same order as the stock it is meant to
#' explain. In the panel of @sec-era-step2 the max-diversity plan reports
#' `cov_diag` = `r fmt(panel["max_div", "cov_diag"], 4)` against an
#' $F_{drift}$ of `r fmt(panel["max_div", "F_drift"], 4)`: the discrepancy between
#' the two lenses is `r fmt(abs(panel["max_div", "cov_diag"] / panel["max_div", "F_drift"]), 1)`
#' times the quantity being reported.
#' 
#' **Threshold.** No absolute one, and not the $\Delta F$ budget -- `cov_diag` is a
#' stock like the two lenses it separates. Compare it with $F_{drift}$ in the same
#' row, as just done, and with the resampled null: the `null_sd` row of
#' @tbl-era-signature puts the max-diversity plan
#' `r fmt(abs(z["max_div", "cov_diag"]), 1)` s.d. out, which is the statement that
#' the covariance was induced by the management rather than by the sampling.
#' 
#' ### Step 4 -- Regress $\log(1 - F)$ on cycle, and read $R^2$ {#sec-era-step4}
#' 
#' A single cycle's $F$ is a stock and cannot be compared to a rate target. The
#' rate comes from the trajectory. Before trusting the regression on a real
#' programme, calibrate it on a case whose answer is known.
#' 
#' The known case is the drift model of @eq-hp-drift: with $n_{gam}$ allele copies
#' sampled per cycle, $\Delta F = 1/n_{gam}$ and $N_e = n_{gam}/2$, so a
#' **crossing block** of $n$ plants ($n_{gam} = 2n$, $N_e = n$) and a pool
#' **re-derived as $n$ doubled-haploid lines** ($n_{gam} = n$, $N_e = n/2$) differ
#' by a factor of two. The DH regime is literally what `next_pool()` does in
#' @sec-cycles: one Bernoulli draw per locus per new line. What this step adds is
#' the calibration of the $\log(1 - F)$ regression against those two known rates;
#' @tbl-era-traj-block gives the crossing-block trajectory.
#' 
## -----------------------------------------------------------------------------
#| label: era-traj-setup
# One heterotic pool, n_gam allele copies sampled per cycle, n_cyc cycles,
# `reps` independent replicates. `pull` first moves every frequency a fixed
# fraction toward 0.5: a caricature of a heterozygosity-maximising constraint,
# not an optimiser.
pool_traj <- function(n_gam, m, n_cyc, pull = 0, reps = 20, seed = 11) {
  out <- vector("list", reps)
  for (r in seq_len(reps)) {
    set.seed(seed + r)
    p0 <- runif(m, 0.05, 0.95)
    s2 <- p0 * (1 - p0)
    p  <- p0
    rows <- vector("list", n_cyc + 1L)
    for (t in 0:n_cyc) {
      rows[[t + 1L]] <- data.frame(
        rep = r, cycle = t,
        F_hom    = 1 - mean(p * (1 - p) / s2),
        F_drift  = mean((p - p0)^2 / s2),
        cov_diag = 2 * mean((p0 - 0.5) * (p - p0) / s2))
      p <- rbinom(m, n_gam, p + pull * (0.5 - p)) / n_gam
    }
    out[[r]] <- do.call(rbind, rows)
  }
  do.call(rbind, out)
}

per_cycle <- function(tr, n_gam) {
  a <- aggregate(cbind(F_hom, F_drift, cov_diag) ~ cycle, tr, mean)
  a$expected <- 1 - (1 - 1 / n_gam)^a$cycle
  # One s.d. per lens: the two lenses are not equally noisy across replicates,
  # so a deviation has to be compared with the s.d. of the lens it came from.
  a$sd_hom   <- aggregate(F_hom ~ cycle, tr, sd)$F_hom
  a$sd_drift <- aggregate(F_drift ~ cycle, tr, sd)$F_drift
  a
}

# dF from the slope, not from its first-order approximation.
dF_fit <- function(a, col) {
  d <- a[a$cycle > 0, ]                 # cycle 0 is identically zero by construction
  f <- lm(log(1 - d[[col]]) ~ cycle, d)
  b <- coef(f)[["cycle"]]
  c(dF = 1 - exp(b), Ne = 1 / (2 * (1 - exp(b))), R2 = summary(f)$r.squared)
}

n_line <- 50
n_cyc  <- 12
n_rep  <- 20
n_single <- 200                         # single-replicate trajectories of the R^2 check
pull_m <- 0.05                          # the caricature pull of the managed arm
# Table captions of this step, built from the run parameters of this chunk.
seeds_traj <- formals(pool_traj)[["seed"]] + c(1, n_rep)
cap_block <- sprintf(paste(
  "Unmanaged crossing block of %d plants (%d allele copies sampled per cycle)",
  "over %d cycles: per-cycle means over %d replicates of %d loci (`pool_traj()`,",
  "seeds %d to %d) of F_hom, F_drift and cov_diag against the base frozen at",
  "cycle 0. expected: the closed form 1 - (1 - 1/n_gam)^t; sd_hom, sd_drift:",
  "between-replicate standard deviations of the two lenses. Dimensionless."),
  n_line, 2 * n_line, n_cyc, n_rep, book_cfg$m, seeds_traj[1], seeds_traj[2])
cap_nfit <- sprintf(paste(
  "Constant-rate fits of log(1 - F) on cycle (cycles 1 to %d) for both lenses",
  "of the two unmanaged arms: the crossing block of @tbl-era-traj-block (block)",
  "and the same %d lines re-derived as doubled haploids (dh). dF = 1 - exp(slope)",
  "per cycle, the implied Ne = 1/(2 dF), and R2."), n_cyc, n_line)
cap_managed <- sprintf(paste(
  "The crossing block of @tbl-era-traj-block with every frequency moved %g%% of",
  "the way toward 0.5 before each drift step: per-cycle means over the same %d",
  "replicates of F_hom, F_drift and cov_diag against the frozen base, and the",
  "between-replicate standard deviation of F_drift (sd_drift). Dimensionless."),
  100 * pull_m, n_rep)
cap_mfit <- sprintf(paste(
  "Constant-rate fits of log(1 - F) on cycle (cycles 1 to %d) for the two lenses",
  "of the managed arm (@tbl-era-traj-managed): dF = 1 - exp(slope) per cycle, the",
  "implied Ne = 1/(2 dF), and R2. Both R2 values are below the 0.995 threshold of",
  "@sec-era-step4, so neither dF is read as a constant rate."), n_cyc)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-traj-block
#| tbl-cap: !expr cap_block
block  <- per_cycle(pool_traj(2 * n_line, book_cfg$m, n_cyc, reps = n_rep), 2 * n_line)
dh     <- per_cycle(pool_traj(n_line, book_cfg$m, n_cyc, reps = n_rep), n_line)
fmt(block, 5)

#' 
#' The `expected` column is the closed form, not a fit. Both lenses agree with it
#' and with each other, in both regimes (@tbl-era-traj-targets,
#' @tbl-era-traj-drift-fit):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-traj-targets
#| tbl-cap: "Calibration of the two unmanaged arms against the closed form. target_dF, target_Ne: the known rate and effective size (crossing block of n plants: 1/(2n) and n; pool of n doubled-haploid lines: 1/n and n/2); max_deviation: largest absolute deviation of either lens's replicate mean from the closed form over all cycles; sd_hom_final, sd_drift_final: between-replicate standard deviations of the two lenses at the last cycle. Dimensionless except target_Ne, in individuals."
dev <- function(a) max(abs(c(a$F_hom, a$F_drift) - rep(a$expected, 2)))
# The deviation of a mean over n_rep replicates is scaled by the standard error
# of that mean, cycle by cycle and lens by lens (cycle 0 is exactly zero).
dev_se <- function(a) {
  d <- a[a$cycle > 0, ]
  max(abs(d$F_hom - d$expected) / (d$sd_hom / sqrt(n_rep)),
      abs(d$F_drift - d$expected) / (d$sd_drift / sqrt(n_rep)))
}
n_cmp  <- 2 * n_cyc                                  # 2 lenses x n_cyc cycles
z_bonf <- stats::qnorm(1 - 0.025 / n_cmp)            # two-sided 5%, Bonferroni
fit_n <- rbind(block_F_hom   = dF_fit(block, "F_hom"),
               block_F_drift = dF_fit(block, "F_drift"),
               dh_F_hom      = dF_fit(dh, "F_hom"),
               dh_F_drift    = dF_fit(dh, "F_drift"))
# dev_se is reported, not asserted: a normal bound on a s.e. estimated from n_rep
# replicates is approximate, and it fails in some seed families (counted in `fam_fail`).
stopifnot(all(fit_n[, "R2"] >= 0.999))
fam_seeds <- formals(pool_traj)[["seed"]] + 100 * (0:19)     # 20 seed families
fam_dev <- vapply(fam_seeds, function(s0) {
  c(block = dev_se(per_cycle(pool_traj(2 * n_line, book_cfg$m, n_cyc, reps = n_rep,
                                       seed = s0), 2 * n_line)),
    dh    = dev_se(per_cycle(pool_traj(n_line, book_cfg$m, n_cyc, reps = n_rep,
                                       seed = s0), n_line)))
}, c(block = 0, dh = 0))
stopifnot(all(is.finite(fam_dev)), isTRUE(all.equal(unname(fam_dev[, 1]), c(dev_se(block), dev_se(dh)))))
fam_fail <- sum(apply(fam_dev, 2, max) >= z_bonf)
fmt(rbind(crossing_block = c(target_dF = 1 / (2 * n_line), target_Ne = n_line,
                             max_deviation = dev(block),
                             sd_hom_final = block$sd_hom[nrow(block)],
                             sd_drift_final = block$sd_drift[nrow(block)]),
          dh_pool        = c(1 / n_line, n_line / 2, dev(dh),
                             dh$sd_hom[nrow(dh)], dh$sd_drift[nrow(dh)])), 5)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-traj-drift-fit
#| tbl-cap: !expr cap_nfit
fmt(fit_n, 5)

#' 
#' For the crossing block the fitted rates are `r fmt(fit_n["block_F_hom", "dF"], 5)`
#' and `r fmt(fit_n["block_F_drift", "dF"], 5)` against a target of
#' `r fmt(1 / (2 * n_line), 5)`, giving $N_e$ of
#' `r fmt(fit_n["block_F_hom", "Ne"], 1)` and
#' `r fmt(fit_n["block_F_drift", "Ne"], 1)` against the true `r n_line`. For the
#' DH-derived pool of the same `r n_line` lines they are
#' `r fmt(fit_n["dh_F_hom", "dF"], 5)` and `r fmt(fit_n["dh_F_drift", "dF"], 5)`
#' against a target of `r fmt(1 / n_line, 5)`, giving
#' $N_e \approx$ `r fmt(fit_n["dh_F_drift", "Ne"], 0)` against the true
#' `r n_line / 2`. In both regimes the largest deviation of either lens from the
#' closed form (`r fmt(dev(block), 4)` and `r fmt(dev(dh), 4)`) falls on the
#' homozygosity lens; the drift lens deviates by at most
#' `r sprintf("%.4f", max(abs(block$F_drift - block$expected)))` and
#' `r sprintf("%.4f", max(abs(dh$F_drift - dh$expected)))`. The yardstick for a
#' deviation of a mean over `r n_rep` replicates is the standard error of that mean,
#' the between-replicate s.d. divided by $\sqrt{`r n_rep`}$, taken per cycle and per
#' lens: scaled that way the largest deviation over the `r n_cmp` comparisons
#' (`r n_cyc` cycles, two lenses) is `r fmt(dev_se(block), 2)` standard errors for
#' the crossing block and `r fmt(dev_se(dh), 2)` for the DH pool, both below the
#' two-sided 5% Bonferroni bound for `r n_cmp` comparisons,
#' $z =$ `r fmt(z_bonf, 2)`. That is a description of this seed family, not a
#' test: the bound is normal while each s.e. comes from only `r n_rep` replicates,
#' and the comparisons are correlated (one trajectory per replicate feeds all
#' cycles), so the bound is neither guaranteed conservative nor exact. Repeating the
#' two calibrations over `r length(fam_seeds)` seed families (`seed` = `r fam_seeds[1]`,
#' `r fam_seeds[2]`, ..., `r fam_seeds[length(fam_seeds)]`), the larger of the two
#' statistics exceeds `r fmt(z_bonf, 2)` in `r fam_fail` of them, so the chunk does not
#' assert it. The smallest $R^2$ of the four fits is
#' `r fmt(min(fit_n[, "R2"]), 4)`, and the chunk asserts $R^2 \ge 0.999$ on all four
#' (calibrated on this seed family at this scale).
#' 
#' Two things to carry out of that. The regression recovers $N_e$ to within the
#' sampling noise of `r n_rep` replicates of `r book_cfg$m` loci, which is what licenses
#' the $R^2$ threshold of this step's Threshold -- *at this scale only*: `r n_rep` replicates,
#' `r book_cfg$m` loci, `r n_cyc` cycles, one pool, one seed family. And a pool maintained
#' as doubled-haploid lines drifts at twice the rate of a crossing block of the same
#' count, so a programme that recycles `r n_line` DH lines per pool per cycle is
#' running at $N_e \approx$ `r n_line / 2`, not `r n_line`. That factor of two is
#' structural, not a simulation artefact: it is the homozygosity of the DH itself.
#' 
#' A third thing, which is what the $F_{drift}$ section (@sec-era-fdrift) needed and could not
#' compute at that point in the chapter. At cycle `r n_cyc` the unmanaged crossing
#' block stands at $F_{drift} =$ `r fmt(block$F_drift[nrow(block)], 4)` and the DH
#' pool at `r fmt(dh$F_drift[nrow(dh)], 4)`, with **no selection applied in any
#' cycle of either arm**: `pool_traj(pull = 0)` is a binomial resampling of the
#' previous cycle's frequencies and nothing else. A statistic that reaches those
#' values under pure drift is not an accumulated selection intensity, and reading
#' it as one would attribute an intensity to a process that has none.
#' 
#' Now the crossing block again with the caricature constraint switched on (right
#' panel of @fig-era-lens-divergence): every
#' frequency moved `r 100 * pull_m`% of the way toward 0.5 before each drift step, which is what a
#' heterozygosity-maximising objective does to the frequencies without needing an
#' optimiser to do it. @tbl-era-traj-managed gives the trajectory and
#' @tbl-era-traj-managed-fit the two constant-rate fits.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-traj-managed
#| tbl-cap: !expr cap_managed
managed <- per_cycle(pool_traj(2 * n_line, book_cfg$m, n_cyc, pull = pull_m,
                               reps = n_rep), 2 * n_line)
fmt(managed[, c("cycle", "F_hom", "F_drift", "cov_diag", "sd_drift")], 5)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-traj-managed-fit
#| tbl-cap: !expr cap_mfit
stopifnot(isTRUE(all.equal(managed$cov_diag, managed$F_hom - managed$F_drift)))
fit_m <- rbind(F_hom = dF_fit(managed, "F_hom"), F_drift = dF_fit(managed, "F_drift"))
# The calibrated threshold of this step (R^2 < 0.995 = non-constant rate) fires
# on both lenses of the managed arm, so no constant-rate dF or Ne is read off it.
stopifnot(all(fit_m[, "R2"] < 0.995))
inc_m   <- diff(managed$F_drift)                    # per-cycle increments
stock_m <- managed$F_drift[nrow(managed)] / block$F_drift[nrow(block)]
# Caption and alt text of the next figure, built from the run parameters.
cap_div <- sprintf(paste(
  "The two lenses on one heterotic pool over %d cycles, averaged over %d",
  "replicates of %d loci, against a base frozen at cycle 0. Points are replicate",
  "means, filled circles F_drift and triangles F_hom; no dispersion is drawn,",
  "the between-replicate standard deviations are in @tbl-era-traj-block,",
  "@tbl-era-traj-managed and @tbl-era-traj-targets. Left: a crossing",
  "block of %d plants (%d allele copies per cycle). Centre: the same %d lines",
  "re-derived as doubled haploids (%d allele copies per cycle), which drifts at",
  "twice the rate. In both, the closed form 1 - (1 - 1/n_gam)^t is the dashed",
  "line and the two lenses sit on it. Right: the crossing block with every",
  "frequency moved %g%% toward 0.5 before each drift step, where the",
  "homozygosity lens reports a gain of heterozygosity against the frozen base",
  "while the drift lens ends at %.2f times the unmanaged block's value and",
  "rises at a non-constant rate; the dashed line is the same neutral closed",
  "form, here a reference both lenses leave. Nothing is selected in any panel;",
  "the divergence in the right-hand panel is produced by the management rule",
  "alone."),
  n_cyc, n_rep, book_cfg$m, n_line, 2 * n_line, n_line, n_line, 100 * pull_m,
  stock_m)
alt_div <- sprintf(paste(
  "Three panels of F against cycle (0 to %d) for F_drift, F_hom and the",
  "neutral closed form: a %d-plant crossing block, the same lines as doubled",
  "haploids, and the crossing block with a %g%% pull toward 0.5, where F_hom",
  "falls below zero and F_drift rises above the closed form."),
  n_cyc, n_line, 100 * pull_m)
fmt(fit_m, 5)

#' 
## -----------------------------------------------------------------------------
#| label: fig-era-lens-divergence
#| fig-cap: !expr cap_div
#| fig-alt: !expr alt_div
#| fig-width: 6.5
#| fig-height: 3.4
arms <- list(`crossing block` = block, `DH pool` = dh, `pull toward 0.5` = managed)
yl   <- range(unlist(lapply(arms, function(a) c(a$F_hom, a$F_drift, a$expected))))
op <- par(mfrow = c(1, 3), mar = c(4, 4, 2.5, 1))
for (nm in names(arms)) {
  a <- arms[[nm]]
  plot(a$cycle, a$F_drift, type = "o", pch = 19, col = book_pal[["loss"]],
       ylim = yl, xlab = "cycle", ylab = "F against frozen p0",
       main = nm)
  lines(a$cycle, a$F_hom, type = "o", pch = 17, col = book_pal[["ink"]])
  lines(a$cycle, a$expected, lty = 2, col = book_pal[["mid"]])
  abline(h = 0, col = book_pal[["light"]])
  legend("bottomleft", c("F_drift", "F_hom", "closed form"), bty = "n",
         cex = 0.75, pch = c(19, 17, NA), lty = c(1, 1, 2),
         col = book_pal[c("loss", "ink", "mid")])
}
par(op)

#' 
#' @fig-era-lens-divergence puts the three arms side by side. At cycle `r n_cyc` the
#' managed pool reports
#' $F_{hom} =$ `r fmt(managed$F_hom[nrow(managed)], 3)` and
#' $F_{drift} =$ `r fmt(managed$F_drift[nrow(managed)], 3)`, a gap of
#' `r fmt(managed$cov_diag[nrow(managed)], 3)` which is exactly `cov_diag`. The
#' calibrated diagnostic of this step fires on **both** lenses. On
#' $\log(1 - F_{drift})$, $R^2 =$ `r fmt(fit_m["F_drift", "R2"], 4)`, below the
#' 0.995 threshold of this step's Threshold, against `r fmt(fit_n["block_F_drift", "R2"], 5)` in
#' the unmanaged arm; the per-cycle increment of $F_{drift}$ rises from
#' `r fmt(inc_m[1], 4)` in the first cycle to `r fmt(inc_m[length(inc_m)], 4)` in
#' the last, because the deterministic displacement toward 0.5 compounds on the
#' drift. The rate is therefore not constant, and this chapter does not convert
#' the slope (`r fmt(fit_m["F_drift", "dF"], 4)` per cycle, an average over `r n_cyc` cycles and
#' nothing more) into an $N_e$. The comparison that needs no constant rate is the
#' stock: at cycle `r n_cyc` the managed pool's $F_{drift}$ is
#' `r fmt(stock_m, 2)` times the unmanaged crossing block's. The fit on
#' $\log(1 - F_{hom})$ returns a **negative** rate,
#' `r fmt(fit_m["F_hom", "dF"], 4)`, and therefore a negative $N_e$, which is the
#' arithmetic telling you the series it was handed is not an inbreeding trajectory
#' at all; $R^2$ falls to `r fmt(fit_m["F_hom", "R2"], 3)` on that lens against
#' `r fmt(fit_n["block_F_hom", "R2"], 5)` in the unmanaged arm.
#' 
#' The inference, and its limits: a rule that pushes frequencies toward 0.5
#' generates exactly the negative covariance that the `G_0.5` row of
#' @tbl-era-matrix-signs predicts, and it does so with no selection whatsoever.
#' @meuwissen2020 make the corresponding point with random GEBVs: their
#' `G_VR2(~,M)` arm has no directional selection, although it still maximises an
#' index (a random one), and the divergence persists. What this arm does **not**
#' establish is the magnitude -- `pull` = `r pull_m` is a stipulated caricature,
#' not a fitted optimiser, and the stock ratio of `r fmt(stock_m, 2)`
#' would move with `pull`, with $n_{gam}$ and with the ancestral frequency
#' distribution.
#' The direction is algebra; the size is this parameterisation.
#' 
#' The two $R^2$ thresholds of this step were set on means over `r n_rep` replicates,
#' and a programme has one trajectory. The same `pool_traj()` is therefore run
#' as single replicates, `r n_single` seeds, for the unmanaged crossing block and for
#' the managed arm, with the same fits:
#' 
## -----------------------------------------------------------------------------
#| label: era-single-traj
single_r2 <- t(vapply(seq_len(n_single), function(s) {
  nb <- pool_traj(2 * n_line, book_cfg$m, n_cyc, reps = 1, seed = s - 1)
  mg <- pool_traj(2 * n_line, book_cfg$m, n_cyc, pull = pull_m, reps = 1, seed = s - 1)
  c(neutral_hom = dF_fit(nb, "F_hom")[["R2"]], neutral_drift = dF_fit(nb, "F_drift")[["R2"]],
    managed_hom = dF_fit(mg, "F_hom")[["R2"]], managed_drift = dF_fit(mg, "F_drift")[["R2"]])
}, numeric(4)))
sg <- list(
  neutral_below_995 = mean(single_r2[, "neutral_hom"] < 0.995 | single_r2[, "neutral_drift"] < 0.995),
  neutral_below_999 = mean(single_r2[, "neutral_hom"] < 0.999 | single_r2[, "neutral_drift"] < 0.999),
  managed_drift_ge_995 = mean(single_r2[, "managed_drift"] >= 0.995))
stopifnot(sg[["neutral_below_995"]] > 0.5)   # "more often than not" below

#' 
#' Result. Over the `r n_single` single trajectories (seeds 1 to `r n_single`; each
#' the first replicate of a `pool_traj()` call with seed `s - 1`) the unmanaged
#' $R^2$ falls below 0.995 on at least one lens in
#' `r fmt(100 * sg[["neutral_below_995"]], 1)`% and below 0.999 on at least one lens in
#' `r fmt(100 * sg[["neutral_below_999"]], 1)`%, and the managed arm's $F_{drift}$ fit
#' has $R^2 \ge 0.995$ in `r fmt(100 * sg[["managed_drift_ge_995"]], 0)`%.
#' Interpretation: the thresholds of this step separate the arms on an *averaged*
#' series and do not on a single trajectory. There the unmanaged arm, whose rate is
#' constant by construction, would be flagged by the 0.995 rule more often than not, so
#' it is the sampling noise of one replicate, not a change of rate, that depresses
#' $R^2$. What limits this: one scale (`r book_cfg$m` loci, `r n_cyc` cycles,
#' `r 2 * n_line` allele copies per cycle) and one management rule; no threshold for
#' single trajectories is proposed.
#' 
#' **Call.** `lm(log(1 - F) ~ cycle)` on cycles $1..t$, separately for each lens;
#' $\Delta F = 1 - e^{\text{slope}}$, because $1 - F_t = (1 - \Delta F)^t (1 - F_0)$
#' makes the slope $\log(1 - \Delta F)$. The approximation
#' $\Delta F \approx -\text{slope}$ errs by $O(\text{slope}^2)$, a relative error of about $\Delta F / 2$
#' (`r sprintf("%.2f", 100 * (-log(1 - 0.02) / 0.02 - 1))`% at $\Delta F = 0.02$); @sec-cycles fits the same regression to `run_cycles()`
#' output.
#' 
#' **Check.** $R^2$ on both fits, and the sign of $\Delta F$.
#' 
#' **Warning sign.** A negative fitted $\Delta F$ (the series is not an inbreeding
#' series), or an $R^2$ that is high while the two lenses disagree in sign -- a
#' smooth curve through the wrong quantity.
#' 
#' **Threshold.** Calibrated on one seed family (@tbl-era-traj-drift-fit,
#' @tbl-era-traj-managed-fit), on averaged series: the four neutral fits give $R^2 \ge$
#' `r fmt(min(fit_n[, "R2"]), 5)` (a margin of
#' `r sprintf("%.5f", min(fit_n[, "R2"]) - 0.999)` over the asserted 0.999) and the two managed
#' fits $R^2 \le$ `r fmt(max(fit_m[, "R2"]), 5)` (a margin of
#' `r sprintf("%.5f", 0.995 - max(fit_m[, "R2"]))` under 0.995). The $R^2$ was not repeated in this chapter over the seed families
#' that `fam_dev` uses for the deviation statistic, and the thresholds were set from
#' the same data they are read on; treat $R^2 < 0.995$ on an averaged series as a
#' non-constant rate at this scale only, do not apply it to a single trajectory (the
#' single-replicate run of this step), and recalibrate at another number of replicates, loci
#' or cycles. $R^2$ says *that* the rate is not constant, not *why*: a decelerating,
#' saturating series depresses it too, and @sec-cycles shows that case -- there the
#' diagnostic fires on the **unconstrained** run, but it also fires on the
#' $\alpha_{\max} = 0.02$ arm and the neutral arm falls under 0.999 there, so the
#' threshold does not separate the arms in that chapter.
#' 
#' ### Step 5 -- Audit on loci that did not enter the management {#sec-era-step5}
#' 
#' The constraint is met on the panel it is computed on. Whether it is met anywhere
#' else is a separate measurement, and it needs loci that did not enter the
#' management. Split the marker panel in two, manage on one half, and read the
#' report on the other (@tbl-era-audit, @tbl-era-audit-gaps).
#' 
#' Which rows leave the audit half unseen depends on A5. The max-diversity plan
#' (`w = 0`) never reads the index, so for it the audit half is unseen. The
#' index-weighted plan (`w = 1`) selects on an index whose trait effects sit at
#' **every** marker, the audit half included -- the chunk asserts that the index of
#' the management context is the full-panel index -- so its audit-half reading is the
#' response of a selection that did see those loci through the trait, and the row
#' is reported as such, not as an off-panel reading.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-audit
#| tbl-cap: "Split-panel audit. Two 60-hybrid selections made on the odd-numbered markers only (management half): the max-diversity greedy (`w = 0`, which never reads the index) and the index-weighted greedy (`w = 1`, which selects on an index with effects at every marker, so the even-numbered half is not unseen for it). Each is scored on the management half (rows ending managed) and on the even-numbered markers (rows ending audit), against the corresponding slice of the frozen base. Dimensionless."
mgmt  <- seq(1, ctx$m, by = 2)
audit <- seq(2, ctx$m, by = 2)
split_ctx <- function(cx, k) {
  build_ctx(X = cx$X[, k], f = molecular_coancestry(cx$X[, k]), G = NULL,
            traits = cx$traits, ped = cx$ped, n_lines = cx$n_lines,
            pool = cx$pool, fL = cx$fL, cfg = NULL)
}
sub_ctx <- function(k) split_ctx(ctx, k)
c_mgmt <- sub_ctx(mgmt)
c_audit <- sub_ctx(audit)
# The base of each half is the corresponding slice of the full base, and the
# index is untouched: only the marker set differs.
stopifnot(isTRUE(all.equal(c_mgmt$p0, ctx$p0[mgmt])),
          isTRUE(all.equal(c_mgmt$index, ctx$index)))

i_div <- sel_greedy(c_mgmt, 60, w = 0)     # maximise diversity on the mgmt half
i_bal <- sel_greedy(c_mgmt, 60, w = 1)
cols <- c("He", "F_hom", "F_drift", "cov_diag")
aud <- rbind(max_div_managed = freq_metrics(i_div, c_mgmt)[cols],
             max_div_audit   = freq_metrics(i_div, c_audit)[cols],
             index_managed   = freq_metrics(i_bal, c_mgmt)[cols],
             index_audit     = freq_metrics(i_bal, c_audit)[cols])
fmt(as.data.frame(aud), 4)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-audit-gaps
#| tbl-cap: "Audit-half minus management-half value of F_hom and F_drift for the two selections of @tbl-era-audit."
gaps <- rbind(max_div = aud["max_div_audit", ] - aud["max_div_managed", ],
              index   = aud["index_audit", ]   - aud["index_managed", ])
fmt(as.data.frame(gaps[, c("F_hom", "F_drift")]), 4)

#' 
#' The two tables are one founder draw. A gap needs a yardstick, and the yardstick
#' is the sampling noise of the split: random 60-hybrid subsets, each scored on both
#' halves, give a distribution of audit-minus-management gaps and a null for each
#' half. @tbl-era-audit-null puts the selections of @tbl-era-audit against those
#' nulls, on data seed 1 and on twenty founder draws:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-audit-null
#| tbl-cap: "Split-panel audit against random-subset nulls, data seed 1 and twenty founder draws (data seeds 1 to 20). For each draw, 300 random 60-hybrid subsets (seed 7) scored on both halves give the null of the audit-minus-management F_hom gap and the null of F_drift on each half. z_div_gap_hom: F_hom gap of the max-diversity plan in s.d. of the random-subset gap; z_div_managed_drift, z_div_audit_drift: F_drift of the max-diversity plan on each half in s.d. of that half's null; z_index_audit_drift, z_index_audit_hom: F_drift and F_hom of the index-weighted plan on the audit half in s.d. of the audit-half null. Columns: data seed 1, then smallest, median and largest over the twenty draws. Dimensionless."
audit_run <- function(cx, B = 300, seed = 7) {
  cm <- split_ctx(cx, seq(1, cx$m, by = 2))
  ca <- split_ctx(cx, seq(2, cx$m, by = 2))
  d_i <- sel_greedy(cm, 60, w = 0)
  b_i <- sel_greedy(cm, 60, w = 1)
  lens <- c("F_hom", "F_drift")
  set.seed(seed)
  rnd <- t(vapply(seq_len(B), function(b) {
    i <- sample.int(cx$N, 60)
    c(freq_metrics(i, cm)[lens], freq_metrics(i, ca)[lens])
  }, numeric(4)))
  colnames(rnd) <- c("hom_m", "drift_m", "hom_a", "drift_a")
  gap <- rnd[, "hom_a"] - rnd[, "hom_m"]
  zz  <- function(v, ref) (v - mean(ref)) / stats::sd(ref)
  dm <- freq_metrics(d_i, cm)[lens]; da <- freq_metrics(d_i, ca)[lens]
  ba <- freq_metrics(b_i, ca)[lens]
  c(F_hom_managed       = dm[["F_hom"]], F_hom_audit = da[["F_hom"]],
    gap_null_sd         = stats::sd(gap),
    z_div_gap_hom       = zz(da[["F_hom"]] - dm[["F_hom"]], gap),
    z_div_managed_drift = zz(dm[["F_drift"]], rnd[, "drift_m"]),
    z_div_audit_drift   = zz(da[["F_drift"]], rnd[, "drift_a"]),
    z_index_audit_drift = zz(ba[["F_drift"]], rnd[, "drift_a"]),
    z_index_audit_hom   = zz(ba[["F_hom"]], rnd[, "hom_a"]))
}
aud1  <- audit_run(ctx)
aud20 <- t(vapply(1:20, function(s)
  audit_run(simulate_data(utils::modifyList(book_cfg, list(seed = s)))),
  numeric(8)))
zc <- c("z_div_gap_hom", "z_div_managed_drift", "z_div_audit_drift",
        "z_index_audit_drift", "z_index_audit_hom")
fmt(data.frame(seed_1 = aud1[zc], min = apply(aud20[, zc], 2, min),
               median = apply(aud20[, zc], 2, stats::median),
               max = apply(aud20[, zc], 2, max)), 2)

#' 
#' Result. The plan that maximises diversity on the management half reports
#' $F_{hom} =$ `r sprintf("%.4f", aud["max_div_managed", "F_hom"])` there and
#' $F_{hom} =$ `r sprintf("%.4f", aud["max_div_audit", "F_hom"])` on the half it never saw:
#' on this draw the sign reverses. Its drift readings are
#' `r fmt(aud["max_div_managed", "F_drift"], 4)` and
#' `r fmt(aud["max_div_audit", "F_drift"], 4)` -- practically the same number on
#' both halves, a gap of `r sprintf("%.4f", gaps["max_div", "F_drift"])` against
#' `r sprintf("%.4f", gaps["max_div", "F_hom"])` on the homozygosity lens. That $F_{hom}$ gap is
#' `r fmt(aud1[["z_div_gap_hom"]], 1)` s.d. of the random-subset gap (s.d.
#' `r fmt(aud1[["gap_null_sd"]], 4)`). Over the twenty draws, the managed-half
#' $F_{hom}$ is negative on `r sum(aud20[, "F_hom_managed"] < 0)` of 20 and the
#' audit-half $F_{hom}$ is positive on `r sum(aud20[, "F_hom_audit"] > 0)` of 20, so
#' the sign reverses on the latter count and not on every draw; the $F_{hom}$ gap is
#' between `r fmt(min(aud20[, "z_div_gap_hom"]), 1)` and
#' `r fmt(max(aud20[, "z_div_gap_hom"]), 1)` s.d. of the random-subset gap. The
#' $F_{drift}$ of this plan stands at z = `r fmt(aud1[["z_div_managed_drift"]], 1)`
#' and `r fmt(aud1[["z_div_audit_drift"]], 1)` against the nulls of the management
#' and audit halves, close to each other on every draw
#' (largest absolute difference `r fmt(max(abs(aud20[, "z_div_audit_drift"] - aud20[, "z_div_managed_drift"])), 1)`)
#' and above zero on this draw. Over the twenty draws the managed-half z is above 0 on
#' `r sum(aud20[, "z_div_managed_drift"] > 0)` of 20 and above 2 on
#' `r sum(aud20[, "z_div_managed_drift"] > 2)` of 20 (smallest
#' `r fmt(min(aud20[, "z_div_managed_drift"]), 2)`), and the audit-half z is above 0 on
#' `r sum(aud20[, "z_div_audit_drift"] > 0)` of 20 and above 2 on
#' `r sum(aud20[, "z_div_audit_drift"] > 2)` of 20 (smallest
#' `r fmt(min(aud20[, "z_div_audit_drift"]), 2)`). The same plan optimised and read on
#' the full panel, over the same twenty draws and the same null size
#' (`era-full-panel-20`, @sec-era-step2), has an $F_{drift}$ z between
#' `r fmt(min(full20[, "z_full_drift"]), 1)` and `r fmt(max(full20[, "z_full_drift"]), 1)`,
#' above 2 on `r sum(full20[, "z_full_drift"] > 2)` of 20 (seed 1:
#' `r fmt(z["max_div", "F_drift"], 2)`). On half the markers, then, this plan pays a
#' drift cost against random subsets on both halves that it does not pay on the full
#' panel; why is not explained here, and no mechanism is claimed.
#' 
#' The index-weighted row is a different object. Its $F_{hom}$ gap is small
#' (`r sprintf("%.4f", gaps["index", "F_hom"])`), but its $F_{drift}$ on the audit
#' half is z = `r fmt(aud1[["z_index_audit_drift"]], 1)` against the audit-half null
#' (between `r fmt(min(aud20[, "z_index_audit_drift"]), 1)` and
#' `r fmt(max(aud20[, "z_index_audit_drift"]), 1)` over the twenty draws): directional
#' selection on a trait with effects at the audit loci moves those loci's
#' frequencies, as it must.
#' 
#' The audit of @tbl-era-audit-null reads the *monitored* criterion's descendants, $F_{hom}$ and
#' $F_{drift}$, but the criterion the max-diversity plan actually maximised is gene
#' diversity on the management half. Its own managed-to-audit gap, against the same
#' kind of random-subset null (300 subsets of 60, seed 7, same twenty draws), is
#' the contrast that tells whether the $F_{hom}$ gap is specific to that lens
#' (@tbl-era-audit-gd):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-audit-gd
#| tbl-cap: "The criterion the max-diversity plan maximises, gene diversity GD = 1 - theta from the coancestry of each half of the markers, on the management half and on the audit half, over twenty founder draws (data seeds 1 to 20), each against its own random-subset null (300 random 60-hybrid subsets, seed 7). z_managed, z_audit: GD of the plan on each half in s.d. of that half's null; z_gap: audit-minus-management GD gap in s.d. of the random-subset gap. Rows: smallest, median and largest over the twenty draws. Dimensionless."
gd_gap_run <- function(cx, B = 300, seed = 7) {
  cm <- split_ctx(cx, seq(1, cx$m, by = 2))
  ca <- split_ctx(cx, seq(2, cx$m, by = 2))
  d_i <- sel_greedy(cm, 60, w = 0)
  gdf <- function(i) c(gene_diversity(i, cm), gene_diversity(i, ca))
  set.seed(seed)
  rnd <- t(vapply(seq_len(B), function(b) gdf(sample.int(cx$N, 60)), numeric(2)))
  gap <- rnd[, 2] - rnd[, 1]
  g <- gdf(d_i)
  c(z_managed = (g[1] - mean(rnd[, 1])) / stats::sd(rnd[, 1]),
    z_audit   = (g[2] - mean(rnd[, 2])) / stats::sd(rnd[, 2]),
    z_gap     = ((g[2] - g[1]) - mean(gap)) / stats::sd(gap))
}
gd20 <- t(vapply(1:20, function(s)
  gd_gap_run(simulate_data(utils::modifyList(book_cfg, list(seed = s)))), numeric(3)))
fmt(rbind(min = apply(gd20, 2, min), median = apply(gd20, 2, stats::median),
          max = apply(gd20, 2, max)), 2)

#' 
#' Result. The plan's gene diversity stands `r fmt(min(gd20[, "z_managed"]), 1)` to
#' `r fmt(max(gd20[, "z_managed"]), 1)` null s.d. above random subsets on the half it
#' maximised it on, and on the other half it stands between
#' `r fmt(min(gd20[, "z_audit"]), 1)` and `r fmt(max(gd20[, "z_audit"]), 1)` s.d., below
#' the random-subset mean on `r sum(gd20[, "z_audit"] < 0)` of 20 draws. Its audit-minus-management gap is
#' between `r fmt(min(gd20[, "z_gap"]), 1)` and `r fmt(max(gd20[, "z_gap"]), 1)` s.d. of
#' the random-subset gap, in the same sense as the $F_{hom}$ gap (the optimised
#' criterion falls off the panel, $F_{hom}$ rises), and its size is of the order of
#' the $F_{hom}$ gap of @tbl-era-audit-null (`r fmt(min(aud20[, "z_div_gap_hom"]), 1)`
#' to `r fmt(max(aud20[, "z_div_gap_hom"]), 1)` s.d.).
#' 
#' Interpretation. For the max-diversity plan, the only row whose audit half is
#' unseen, the $F_{hom}$ of the audit half exceeds that of the managed half by more
#' than the sampling noise of the split on every draw. Read alone, that is a failure
#' of the homozygosity lens to generalise; the contrast of @tbl-era-audit-gd says it is not shown to
#' be specific to that lens, because the criterion the plan maximised shows a gap of the
#' same size off its panel. The audit therefore cannot separate a shrinkage specific to
#' $F_{hom}$ from the optimism of any criterion maximised on one half of the markers,
#' and no optimiser on a drift-lens criterion was run for contrast. What the
#' measurements do support is the narrower statement that what is raised on the
#' monitored panel is raised far less at unmonitored markers, and that the drift
#' lens reads the same on both halves. For the index-weighted plan, the
#' small $F_{hom}$ gap says nothing about the design of the audit, because that row
#' is a selection response on the audit loci; it is **not** a noise reference for the
#' split, and nothing about the max-diversity result was inferred from it. Two limits.
#' First, in this simulation loci are in linkage equilibrium within pool
#' (assumption A5), so the two halves are as independent as a split panel can be.
#' With real linkage disequilibrium the audit half would be correlated with the management
#' half and the measured gap is expected to shrink, which would make the audit *less*
#' sensitive; that direction is an expectation from the algebra of the split and no run
#' with linkage disequilibrium measures it here. In addition, both halves of this
#' simulated panel carry trait effects (A5), so the audit separates an unmonitored
#' *marker* from a monitored one and cannot separate a marker from a causal locus
#' (the marker-versus-QTL limit of A5). Second, this is a one-cycle measurement at
#' the teaching scale on twenty founder draws; no cycle-by-cycle version of this audit
#' is run anywhere in this book.
#' 
#' **Call.** Two contexts over disjoint marker sets, both anchored on slices of the
#' same frozen $p_0$; `freq_metrics()` on each.
#' 
#' **Check.** The $F_{hom}$ and $F_{drift}$ gaps between managed and audit halves,
#' read against random-subset nulls on each half.
#' 
#' **Warning sign.** A sign reversal in $F_{hom}$, as in @tbl-era-audit-null. Also a *large* gap in
#' $F_{drift}$, which would mean the management is not even controlling drift off
#' its own panel.
#' 
#' **Threshold.** The gap should be compared with the sampling noise of the split:
#' the s.d. of the audit-minus-management gap over random subsets (here
#' `r fmt(aud1[["gap_null_sd"]], 4)` for $F_{hom}$, data seed 1), not with the gap of
#' a selection that used the index, which is a selection response, as @tbl-era-audit-null shows.
#' 
#' ### Step 6 -- Read the two pools separately, and never $F_{ST}$ alone {#sec-era-step6}
#' 
#' Everything so far is a single-population reading. A hybrid programme has two
#' pools, and a single global $\tfrac{1}{2}\mathbf{c}'\mathbf{G}\mathbf{c}$ cannot
#' express a constraint on each. Within pool, limit $\Delta F$. Between pools, the
#' divergence $GD_{BS}$ is monitored, neither minimised nor made a target; this chapter
#' carries no dominance model (A7), so it says nothing of what divergence is worth in
#' heterosis. @sec-heterosis shows, for inbred parents and the complete factorial,
#' that $2\,GD_{WI\text{-}hyb} = GD_T + GD_{BS}$ (@eq-het-wi-hyb); the identity needs
#' those two conditions and no assumption on dominance. That a gain in $GD_{BS}$ is
#' not a gain in the total does not follow from it, because $GD_{BS}$ enters the sum
#' with $GD_T$ held fixed; it follows from the neutral trade
#' $GD_T + GD_{BS} = 1 - \theta_{AB}$ (@sec-heterosis-flat), which holds under flat
#' dominance, and @sec-stages Trap 3 states the corresponding warning that $F_{ST}$
#' is the wrong target to maximise. @tbl-era-pools reads the two pools
#' separately for four selections, and @tbl-era-pools-usage gives the line usage behind them.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-pools
#| tbl-cap: "Pool-level diversity for four 60-hybrid selections: one random draw (seed 31), truncation on the index, the max-diversity greedy (`w = 0`) and the index-weighted greedy with at most 4 hybrids per line (`max_use = 4`). GD: 1 - theta from f; index: mean index of the selected hybrids, in index standard deviations; theta_A, theta_B: within-pool coancestry; GD_T, GD_BS, F_ST: the partition of `gd_partition()`. Dimensionless except index."
pool_row <- function(i) {
  c(GD = gene_diversity(i, ctx), index = mean(ctx$index[i]),
    theta_pools(i, ctx)[c("theta_A", "theta_B")],
    gd_partition(i, ctx)[c("GD_T", "GD_BS", "F_ST")],
    ne_lines_pool(i, ctx), Ne_parents = ne_parents(i, ctx),
    max_line = max_line_use(i, ctx))
}
set.seed(31)
pr <- rbind(random     = pool_row(sample.int(ctx$N, 60)),
            truncation = pool_row(sel_truncation(ctx, 60)),
            max_div    = pool_row(sel_greedy(ctx, 60, w = 0)),
            capped     = pool_row(sel_greedy(ctx, 60, w = 1, max_use = 4)))
stopifnot(isTRUE(all.equal(unname(pr[, "GD"]), unname(pr[, "GD_T"]))))
fmt(as.data.frame(pr[, c("GD", "index", "theta_A", "theta_B", "GD_T", "GD_BS", "F_ST")]), 4)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-pools-usage
#| tbl-cap: "Line usage of the four selections of @tbl-era-pools. Ne_lines_A, Ne_lines_B: effective number of lines used per pool; Ne_parents: effective number of parent lines; max_line: largest number of selected hybrids sharing one line. Ne columns in lines, max_line in hybrids."
fmt(as.data.frame(pr[, c("Ne_lines_A", "Ne_lines_B", "Ne_parents", "max_line")]), 4)

#' 
#' Two gene-diversity columns sit in @tbl-era-pools and they are the **same** quantity
#' reached by two routes, which the `stopifnot()` in the chunk enforces on every
#' render: `GD` is $1 - \theta$ from $\mathbf{f}$ over the selected hybrids
#' (@sec-catalogue), `GD_T` is $1 - \bar f$ from the line-usage weights of the
#' Caballero & Toro partition, and both reduce to
#' $\overline{\bar p_k^2 + (1 - \bar p_k)^2}$ with $\bar p$ the usage-weighted
#' merged frequency, because under A2 a hybrid's marker row is the average of its
#' two parents'. It is the same identity as $H_e = GD_T$ in @sec-era-fhom, and
#' `GD`, `GD_T` and Nei's $H_e$ [@nei1973] are one number on this germplasm. The columns that
#' *are* a different quantity are $GD_{BS}$ and $F_{ST}$: both are built from
#' $\tilde f = (\theta_A + \theta_B)/2$, which no hybrid-level average can
#' reproduce, and both are read in @tbl-era-pools and @tbl-era-s1-identity.
#' 
#' Result (data seed 1, one founder draw; the twenty-draw counts are in
#' @tbl-era-step6-seeds). Truncation on the index costs
#' `r fmt(100 * (1 - pr["truncation", "GD"] / null60$gd_ref), 1)`% of gene
#' diversity against the random baseline -- the $\alpha$ of @sec-catalogue, here
#' against `gd_ref` = `r fmt(null60$gd_ref, 4)`, the mean gene diversity of the
#' `r nrow(null60$cheap)` resampled random subsets of @sec-era-fhom (@sec-baseline),
#' and not against the single `random` row of the table -- and `r fmt(100 * (1 - pr["truncation", "GD"] / pr["max_div", "GD"]), 1)`%
#' against the max-diversity ceiling. Meanwhile $\theta_A$ rises to
#' `r fmt(pr["truncation", "theta_A"], 4)` against
#' $\theta_B =$ `r fmt(pr["truncation", "theta_B"], 4)`, and the effective number
#' of lines used falls to `r fmt(pr["truncation", "Ne_lines_A"], 2)` in pool A
#' against `r fmt(pr["truncation", "Ne_lines_B"], 2)` in pool B. One line appears
#' in `r pr["truncation", "max_line"]` of the 60 hybrids.
#' 
#' The dangerous column is $F_{ST}$. It *rises* from
#' `r fmt(pr["max_div", "F_ST"], 4)` to
#' `r fmt(pr["truncation", "F_ST"], 4)` under truncation, and so does $GD_{BS}$.
#' Read as divergence, the rise is real arithmetic, and this chapter reads nothing
#' more into it (A7). By the Caballero & Toro definitions `gd_partition()` implements
#' [@caballero2002], $GD_{BS} = \tilde f - \bar f$ with
#' $\tilde f = (\theta_A + \theta_B)/2$ and
#' $\bar f = (\theta_A + 2\theta_{AB} + \theta_B)/4$, so concentrating usage inside
#' *one* pool (either) raises $\tilde f$ about twice as fast as it raises $\bar f$ (exactly so at fixed
#' $\theta_{AB}$, which also moves) and therefore
#' raises the between-pool component -- even though the two pools' lines are
#' unchanged and their coancestry matrix $\mathbf{f}^L$ is fixed. All that moved is
#' the weight the selection puts on each line. $GD_{BS}$ is also the smaller term in
#' @tbl-era-pools, between `r fmt(min(pr[, "GD_BS"]), 4)` and `r fmt(max(pr[, "GD_BS"]), 4)`
#' against `r fmt(min(pr[, "GD_T"]), 4)` to `r fmt(max(pr[, "GD_T"]), 4)` for $GD_T$,
#' and the hybrid-level quantity that carries the heterozygosity of the product,
#' realised F1 heterozygosity, has for truncation a z against the random null of
#' `r fmt(z_two["truncation", "F1_het"], 2)` on this draw and below zero on
#' `r sum(seed_z[, "z_trunc_F1het"] < 0)` of the twenty draws of @tbl-era-seeds-z, so
#' the rise of $GD_{BS}$ under truncation is not shown to be a gain in it. $F_{ST}$ then divides by a $GD_T$
#' that fell at the same time -- the `GD_T` column of @tbl-era-pools, from
#' `r fmt(pr["max_div", "GD_T"], 4)` to `r fmt(pr["truncation", "GD_T"], 4)` -- which
#' amplifies the rise: the numerator rises by
#' `r fmt(100 * (pr["truncation", "GD_BS"] / pr["max_div", "GD_BS"] - 1), 0)`% while
#' the denominator falls by
#' `r fmt(100 * (1 - pr["truncation", "GD_T"] / pr["max_div", "GD_T"]), 0)`%. A
#' within-pool collapse and a genuine divergence are indistinguishable in $F_{ST}$,
#' and only the separate $\theta_A$, $\theta_B$ columns tell them apart.
#' 
#' The pattern is not specific to one pool. @tbl-era-usage-concentration concentrates
#' line usage on five equal-weight lines in pool A only, in pool B only and in both,
#' against the uniform usage of the full factorial, on the line coancestry of this
#' data set; each row is the complete factorial of the stated lines, so usage is
#' uniform within each group of lines:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-usage-concentration
#| tbl-cap: "Concentration of line usage on five lines (the first five of each pool) against uniform usage over all lines, on the line coancestry of the teaching-scale data (seed 1): hybrids = all crosses of the stated lines. uniform: 25 x 25 lines; A_only: five pool-A lines x 25 pool-B lines; B_only: 25 x 5; both: 5 x 5. GD_T, GD_BS, F_ST from `gd_partition()`. Dimensionless."
lA <- which(ctx$pool == "A"); lB <- which(ctx$pool == "B")
conc <- function(la, lb) {
  i <- which(ctx$ped$a %in% la & ctx$ped$b %in% lb)
  gd_partition(i, ctx)[c("GD_T", "GD_BS", "F_ST")]
}
uc <- rbind(uniform = conc(lA, lB), A_only = conc(lA[1:5], lB),
            B_only = conc(lA, lB[1:5]), both = conc(lA[1:5], lB[1:5]))
# The same on 20 random choices of five lines per pool: F_ST up and GD_T down vs uniform.
set.seed(41)
uc_rand <- t(vapply(1:20, function(s) {
  la <- sample(lA, 5); lb <- sample(lB, 5)
  r <- rbind(A_only = conc(la, lB), B_only = conc(lA, lb), both = conc(la, lb))
  c(r[, "F_ST"] > uc["uniform", "F_ST"], r[, "GD_T"] < uc["uniform", "GD_T"])
}, logical(6)))
stopifnot(all(uc[-1, "F_ST"] > uc["uniform", "F_ST"]),
          all(uc[-1, "GD_T"] < uc["uniform", "GD_T"]), all(uc_rand))
fmt(as.data.frame(uc), 4)

#' 
#' Result. With usage concentrated on five lines, $F_{ST}$ rises and $GD_T$ falls
#' against uniform usage in all three arms (@tbl-era-usage-concentration), and the same
#' holds in all 120 comparisons (20 random choices of the five lines, three arms, both
#' quantities; seed 41), all inside the one founder draw of data seed 1, so they are
#' repeats of the line choice and not replicates of the draw.
#' Interpretation: $F_{ST}$ rising while $GD_T$ falls is what within-pool concentration
#' produces in pool A, in pool B or in both, so the pattern does not say which pool, and
#' only $\theta_A$ and $\theta_B$ do. It is the arithmetic of usage weights on
#' this line coancestry; no drift of the pools' frequencies enters it, and it is not
#' evidence about divergence.
#' 
#' The twenty founder draws behind the pool table (data seeds 1 to 20, as in
#' @tbl-era-seeds-z) bound what a single draw says. The attribution of the $GD_{BS}$
#' rise to concentration of usage, and not to *which* lines are used, is tested by
#' permuting the truncation usage counts among the lines of each pool (1000 permutations
#' per draw, seed 41), which keeps the concentration and discards line identity (@tbl-era-step6-seeds):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-step6-seeds
#| tbl-cap: "Pool-table quantities over twenty founder draws (data seeds 1 to 20), 60 hybrids. F_ST_trunc, F_ST_maxdiv: F_ST of truncation and of the max-diversity greedy; GD_BS_trunc: GD_BS of truncation; GD_BS_perm: mean GD_BS of 1000 permutations of the truncation usage counts among the lines of each pool (seed 41); z_perm: GD_BS_trunc against that permutation distribution, in its s.d.; GD_BS_random: mean GD_BS of 100 random 60-hybrid subsets (seed 42). Rows: smallest, median and largest over the twenty draws. Dimensionless."
step6_draw <- function(cx, n_perm = 1000) {
  tr <- sel_truncation(cx, 60)
  pa <- gd_partition(tr, cx)
  tp <- theta_pools(tr, cx)
  w  <- line_weights(tr, cx)
  iA <- which(cx$pool == "A"); iB <- which(cx$pool == "B")
  gbs <- function(wA, wB)       # GD_BS = (theta_A + theta_B)/4 - theta_AB/2
    (drop(wA %*% cx$fL %*% wA) + drop(wB %*% cx$fL %*% wB)) / 4 -
      drop(wA %*% cx$fL %*% wB) / 2
  stopifnot(isTRUE(all.equal(gbs(w$A, w$B), pa[["GD_BS"]])))
  set.seed(41)
  perm <- replicate(n_perm, {
    wA <- w$A; wA[iA] <- w$A[sample(iA)]
    wB <- w$B; wB[iB] <- w$B[sample(iB)]
    gbs(wA, wB)
  })
  set.seed(42)
  rnd <- vapply(1:100, function(b) gd_partition(sample.int(cx$N, 60), cx)[["GD_BS"]], 0)
  c(F_ST_trunc = pa[["F_ST"]],
    F_ST_maxdiv = gd_partition(sel_greedy(cx, 60, w = 0), cx)[["F_ST"]],
    thetaA_gt_thetaB = tp[["theta_A"]] > tp[["theta_B"]],
    GD_BS_trunc = pa[["GD_BS"]], GD_BS_perm = mean(perm),
    z_perm = (pa[["GD_BS"]] - mean(perm)) / stats::sd(perm),
    GD_BS_random = mean(rnd))
}
s6 <- t(vapply(1:20, function(s)
  step6_draw(simulate_data(utils::modifyList(book_cfg, list(seed = s)))), numeric(7)))
fmt(rbind(min = apply(s6[, -3], 2, min), median = apply(s6[, -3], 2, stats::median),
          max = apply(s6[, -3], 2, max)), 4)

#' 
#' Result. Over the twenty draws $F_{ST}$ is higher under truncation than under the
#' max-diversity plan on `r sum(s6[, "F_ST_trunc"] > s6[, "F_ST_maxdiv"])` of 20, but
#' $\theta_A > \theta_B$ under truncation on only `r sum(s6[, "thetaA_gt_thetaB"])` of 20,
#' so the pool-A asymmetry quoted from data seed 1 in @tbl-era-pools goes either way across draws.
#' The $GD_{BS}$ of truncation is within 2 s.d. of its permutation distribution on
#' `r sum(abs(s6[, "z_perm"]) < 2)` of 20 draws (z between `r fmt(min(s6[, "z_perm"]), 1)` and
#' `r fmt(max(s6[, "z_perm"]), 1)`), and the permutation mean
#' (`r fmt(min(s6[, "GD_BS_perm"]), 3)` to `r fmt(max(s6[, "GD_BS_perm"]), 3)`) lies above the
#' random-subset mean (`r fmt(min(s6[, "GD_BS_random"]), 3)` to
#' `r fmt(max(s6[, "GD_BS_random"]), 3)`) on `r sum(s6[, "GD_BS_perm"] > s6[, "GD_BS_random"])`
#' of 20. Line identity is not zero: the truncation $GD_{BS}$ departs from the permutation
#' mean by
#' `r fmt(100 * min((s6[, "GD_BS_trunc"] - s6[, "GD_BS_perm"]) / (s6[, "GD_BS_trunc"] - s6[, "GD_BS_random"])), 0)`%
#' to `r fmt(100 * max((s6[, "GD_BS_trunc"] - s6[, "GD_BS_perm"]) / (s6[, "GD_BS_trunc"] - s6[, "GD_BS_random"])), 0)`%
#' of its excess over the random-subset mean, and `r sum(abs(s6[, "z_perm"]) >= 2)` of 20
#' draws lie outside 2 s.d. of the permutation distribution, against about one expected if
#' line identity played no part. Interpretation: at this scale the rise of $GD_{BS}$ under
#' truncation is mostly the concentration of usage, with a smaller contribution of which
#' lines are concentrated on that these twenty draws do not size. What limits it: one scale, one subset size and one selector, and a permutation that
#' keeps the usage counts of truncation, which is not a model of how a programme
#' would concentrate usage.
#' 
#' The limitation to state here rather than hide: `freq_metrics()` computes its two
#' lenses on `ctx$X` against `ctx$p0`, and @sec-era-step1 showed that hybrid base to
#' be $(p_A + p_B)/2$. So $F_{hom}$ and $F_{drift}$ as this package computes them
#' are **pooled over the two pools** and cannot, on their own, tell you which pool
#' eroded. The pool-level attribution comes from three other places: $\theta_A$ and
#' $\theta_B$ (`theta_pools()`), the effective number of lines used per pool
#' (`ne_lines_pool()`), and the pool-level panel `s1_monitor()` (the S1 panel of @sec-stages) returns from the
#' line matrix (@tbl-era-s1-monitor):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-s1-monitor
#| tbl-cap: "The pool-level monitoring panel `s1_monitor()` returns for the founding line matrix (cycle 0, both pools): within-pool and total gene diversity, two definitions of F_ST (Nei's G_ST, and the between-referenced Fst_Wright), status number, per-pool gene diversity and between-pool complementarity of allele frequencies, one row per quantity. Ns_total: status number of the two pools together."
s1 <- s1_monitor(L / 2, pool, cycle = 0)
fmt(data.frame(value = unlist(s1)), 4)  # transposed: one row per quantity

#' 
#' The two panels are the same quantities computed from the two ends of the
#' contract, and on the full factorial -- where line usage is uniform -- they agree
#' exactly (@tbl-era-s1-identity):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-s1-identity
#| tbl-cap: "The two ends of the contract on the full factorial: GD_T and F_ST from `gd_partition()` over all hybrids, against GD_total, Nei's G_ST and the between-referenced Fst_Wright from `s1_monitor()` over the founding line matrix of @tbl-era-s1-monitor. Dimensionless."
gp_full <- gd_partition(seq_len(ctx$N), ctx)
# F_ST as the ratio of marker means of the per-locus standardised variance.
pbar <- (P0["A", ] + P0["B", ]) / 2
fst_var <- mean((P0["A", ] - P0["B", ])^2 / 4) / mean(pbar * (1 - pbar))
stopifnot(isTRUE(all.equal(gp_full[["GD_T"]], s1$GD_total)),
          isTRUE(all.equal(gp_full[["F_ST"]], s1$Gst_Nei)),
          isTRUE(all.equal(gp_full[["F_ST"]], fst_var)))
fmt(data.frame(value = c(
  gd_partition_GD_T = gp_full[["GD_T"]], s1_GD_total = s1$GD_total,
  gd_partition_F_ST = gp_full[["F_ST"]], s1_Gst_Nei = s1$Gst_Nei,
  s1_Fst_Wright = s1$Fst_Wright)), 6)

#' 
#' Note which two agree. `gd_partition()`'s `F_ST` is $GD_{BS}/GD_T$, the Nei
#' $G_{ST}$ form and the standardised-variance form of @sec-subdivided
#' (@eq-f-stats), and it equals `s1_monitor()`'s `Gst_Nei` to machine precision, and
#' also the ratio of marker means $\overline{y^2/4}\,/\,\overline{\bar p\bar q}$, with
#' $y_k = p_{A,k} - p_{B,k}$ the between-pool difference at marker $k$ as in
#' @sec-subdivided,
#' (asserted in the chunk of @tbl-era-s1-identity). `Fst_Wright`, in the code's name (the $F^{\text{btw}}_{ST}$ of @sec-subdivided), is the
#' between-referenced statistic $(\theta_w - \theta_{AB})/(1 - \theta_{AB})$ ($\theta_w$ the census-weighted within-pool and $\theta_{AB}$ the between-pool coancestry; `theta_decompose()` calls the latter `theta_B`, which in `theta_pools()` is within pool B) of
#' `R/05_pipeline_metrics.R`; @sec-subdivided records that the book cites no external
#' source for it, and the label "Wright" is the code's, not a claim about a paper.
#' It is `r fmt(s1$Fst_Wright / s1$Gst_Nei, 2)` times larger than `Gst_Nei` on the
#' same germplasm. Three quantities are therefore in play and must not be confused:
#' the $F_{ST}$ of this chapter ($GD_{BS}/GD_T$, the Nei $G_{ST}$ form, a statistic
#' computed on the pools as they stand), `Fst_Wright` (between-referenced), and the
#' Balding-Nichols parameter [@balding1995] $F_{BN}$ (`fst` of `sim_config`, the divergence by
#' which the founder pools were *generated*, not a statistic of the sampled lines).
#' That is @sec-stages Trap 2, and it is the reason to name the definition in the
#' report rather than the symbol.
#' 
#' **Call.** `theta_pools()`, `gd_partition()`, `ne_lines_pool()`,
#' `max_line_use()`, `ne_parents()` on the selection; `s1_monitor()` on the line
#' matrix of each cycle.
#' 
#' **Check.** $\theta_A$ and $\theta_B$ separately; $F_{ST}$ not maximised (here
#' $GD_{BS}/GD_T$, definition named in the report), with $GD_{BS}$ and $GD_T$
#' reported beside it, since $F_{ST}$ can move through $GD_T$ alone (the Warning sign of this step);
#' the number of distinct lines used per pool. The recommendation is one-sided:
#' @sec-stages Trap 3 says not to push $F_{ST}$ up as a target, and the
#' argument behind it (@sec-heterosis, @sec-heterosis-flat) is against a high value
#' only; no lower edge, no width and no procedure for a band is established in this
#' book.
#' 
#' **Warning sign.** $F_{ST}$ rising while $GD_T$ falls -- by the algebra of this step
#' and @tbl-era-usage-concentration the pattern produced by concentrating line usage
#' within pool A, within pool B or within both, as in the `truncation` row of
#' @tbl-era-pools (one selection on one draw). A loss of within-pool diversity by drift
#' in either pool can produce the same pattern, so on its own it is not evidence of
#' divergence, and it does not say which pool; the $\theta_A$ and $\theta_B$ columns do.
#' Also an `Ne_lines` asymmetry between pools of the size in the `truncation` row of
#' @tbl-era-pools-usage (`r fmt(pr["truncation", "Ne_lines_A"], 1)` against
#' `r fmt(pr["truncation", "Ne_lines_B"], 1)`); what twenty draws tabulate
#' (@tbl-era-step6-seeds) is the sign of $\theta_A - \theta_B$, which goes either way, and
#' `Ne_lines` over draws is not tabulated.
#' 
#' **Threshold.** A per-line usage cap is the direct instrument: the `capped` row
#' is `sel_greedy(ctx, 60, w = 1, max_use = 4)`, which holds
#' $|\theta_A - \theta_B|$ at
#' `r fmt(abs(pr["capped", "theta_A"] - pr["capped", "theta_B"]), 4)` and both
#' pools above `r fmt(min(pr["capped", c("Ne_lines_A", "Ne_lines_B")]), 1)`
#' effective lines, against an index of `r fmt(pr["capped", "index"], 2)` where
#' truncation reached `r fmt(pr["truncation", "index"], 2)`. That index difference
#' is the price. @sec-cycles does not run this arm (truncation with a cap of 4 and no
#' budget); it runs caps of 6 and 3 under $\alpha_{\max} = 0.02$ and finds neither
#' repaid in index by cycle 15. `max_use`
#' defaults to `NULL` everywhere in this package, so the cap is opt-in.
#' 
#' ::: {.callout-tip}
#' ## The diagnostic nobody runs
#' 
#' Schemes based on IBD selected many parents in
#' @meuwissen2020; VanRaden-style schemes selected few. If your
#' optimal-contribution run is delivering high gain with a suspiciously small
#' number of parents and $\Delta F$ on target, compute $F_{hom}$ and $F_{drift}$
#' separately on a panel **not used** in the management (@sec-era-step5). The
#' difference between them is what a single-lens report leaves out; that is
#' @meuwissen2020's finding for their schemes, and for the plan this chapter runs
#' (max-diversity greedy, a `G_0.5` stand-in) the full-panel drift excess is not
#' measurable (@sec-era-step2); what its half-panel audit shows is the $F_{hom}$ gap
#' between panels (@sec-era-step5). This book's
#' implementation is `ne_parents()`, which @sec-case-study reports alongside the
#' two lenses for every scenario. @tbl-era-pools and @tbl-era-pools-usage are the small
#' version of the same diagnostic: between the `random` and `truncation` rows
#' gene diversity falls by
#' `r sprintf("%.1f", 100 * (1 - pr["truncation", "GD"] / pr["random", "GD"]))`%
#' (against the single `random` draw, the baseline @sec-era-step2 shows is no control, so read the
#' comparison that follows as an order of magnitude) while the effective number of parents falls from
#' `r sprintf("%.1f", pr["random", "Ne_parents"])` to
#' `r sprintf("%.1f", pr["truncation", "Ne_parents"])`, which is
#' `r sprintf("%.0f", 100 * (1 - pr["truncation", "Ne_parents"] / pr["random", "Ne_parents"]))`%
#' -- the two relative drops differ by a factor of
#' `r sprintf("%.0f", (1 - pr["truncation", "Ne_parents"] / pr["random", "Ne_parents"]) / (1 - pr["truncation", "GD"] / pr["random", "GD"]))`.
#' A budget written on gene diversity alone is therefore a weak constraint on the
#' parent count, and the `capped` row -- the same greedy with `max_use = 4` -- is
#' what holding the parent count directly costs:
#' `r sprintf("%.1f", pr["capped", "Ne_parents"])` effective parents at an index
#' of `r fmt(pr["capped", "index"], 2)` where truncation reached
#' `r fmt(pr["truncation", "index"], 2)`. Measured on one candidate set at the
#' teaching scale, with a single random draw as the `random` row.
#' :::
#' 
#' ### Step 7 -- Check the matrix you are about to invert {#sec-era-step7}
#' 
#' ::: {.callout-note}
#' ## An implementation note that is routinely ignored
#' 
#' `G_VR1`, `G_VR2`, `G_0.5` and `G_i(p)` are all only **semi**-definite positive,
#' so every one of them needs a ridge $\varepsilon$ added to the diagonal
#' ($\varepsilon = 0.01$ in @meuwissen2020, their Methods, where it is written
#' $\alpha$; renamed here because $\alpha$ is the diversity loss in this book) before it can be inverted and before
#' the optimal-contribution algorithm will run. $\mathbf{A}$ and `G_LA` are
#' positive definite by construction.
#' 
#' **The mechanism is not the same for all four, and the difference matters here.**
#' @meuwissen2020 (their Methods) attribute the zero eigenvalue of all four to the
#' centring of the genotypes; for `G_0.5` this chapter departs from that, and
#' @tbl-era-centering-vs-structure shows why. For the centred VanRaden forms it is the
#' centring: in this book's `vanraden_G()`, $\mathbf{Z}$ is centred on the
#' *scored population's own* allele frequencies, so its columns sum to zero over
#' individuals, the constant vector lies in the null space and one degree of
#' freedom is gone by construction. That centring is this book's construction, not
#' claimed to be @vanraden2008's, who is cited for the form of $\mathbf{G}$ only (the
#' paper's abstract speaks of base-population frequencies, and @meuwissen2020 write
#' $\mathbf{Z}$ with $p_0$); centred on base frequencies the columns would not sum
#' to zero exactly, and the exact argument of this step would not apply as stated. For `G_0.5` $= 4\mathbf{f} - 2\mathbf{J}$ --
#' an affine map of the molecular coancestry this book calls $\mathbf{f}$, with
#' $\mathbf{J}$ the $N \times N$ matrix of ones -- it is **not** the centring:
#' $\mathbf{f}$ is not centred on anything and stays in $[0, 1]$ by design
#' (@sec-coancestry), and `G_0.5` inherits non-zero row sums from it. Their
#' deficiency has a different cause, derived at @eq-era-rank. Both statements are checkable:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-centering-vs-structure
#| tbl-cap: "Centring against structure on the full factorial. f_equals_half_plus_gram: largest absolute difference between f and 0.5 + 2 Z_h Z_h'/m; f_rowsum_min, f_rowsum_max, G05_rowsum_min: extreme row sums of f and of G_0.5; G_sum: sum of all elements of VanRaden's G; G_rowsum_max_abs: largest absolute row sum of G; rank_f, rank_G05, rank_G: numerical ranks (`qr()`); n_lines: parent lines L; N: hybrids. Four significant digits."
Zh  <- ctx$X - 0.5
G05 <- 4 * ctx[["f"]] - 2                       # G_0.5 = 4f - 2J
rkf <- qr(ctx[["f"]])$rank
rkG <- qr(ctx[["G"]])$rank
rk05 <- qr(G05)$rank
# Identities: f is half plus a Gram matrix; VanRaden G sums to zero (centring).
stopifnot(isTRUE(all.equal(ctx[["f"]], 2 * tcrossprod(Zh) / ctx$m + 0.5)),
          isTRUE(all.equal(G05, 8 * tcrossprod(Zh) / ctx$m)),
          abs(sum(ctx[["G"]])) < 1e-8,
          min(rowSums(G05)) > 0)
# Measured on this data set, not theorems: rank(G) = rank(f) - 1 and
# rank(G_0.5) = rank(f) (G_0.5 = 4 f - 2 J is affine in f, not equal to it).
stopifnot(rkG == rkf - 1, rk05 == rkf)
data.frame(value = formatC(c(
  f_equals_half_plus_gram = max(abs(ctx[["f"]] -
                                      (2 * tcrossprod(Zh) / ctx$m + 0.5))),
  f_rowsum_min            = min(rowSums(ctx[["f"]])),
  f_rowsum_max            = max(rowSums(ctx[["f"]])),
  G05_rowsum_min          = min(rowSums(G05)),
  G_sum                   = sum(ctx[["G"]]),
  G_rowsum_max_abs        = max(abs(rowSums(ctx[["G"]]))),
  rank_f = rkf, rank_G05 = rk05, rank_G = rkG, n_lines = ctx$n_lines, N = ctx$N), digits = 4, format = "g"))

#' 
#' $\mathbf{f} = 0.5 + \tfrac{2}{m}\mathbf{Z}_h\mathbf{Z}_h'$ with
#' $\mathbf{Z}_h = \mathbf{X} - \tfrac12\mathbf{J}_{N \times m}$ (the hybrid marker matrix centred at 0.5, with $\mathbf{J}_{N \times m}$ the $N \times m$ matrix of ones), to machine precision -- a Gram matrix plus the
#' positive rank-one term $0.5\,\mathbf{1}\mathbf{1}'$, hence positive
#' semi-definite, and with row sums nowhere near zero (`f_rowsum_min` of @tbl-era-centering-vs-structure), so
#' neither $\mathbf{1}$ nor any other constant vector is in its null space. The
#' same holds for `G_0.5` $= \tfrac{8}{m}\mathbf{Z}_h\mathbf{Z}_h'$ (the
#' $0.5\,\mathbf{J}$ term cancels in $4\mathbf{f} - 2\mathbf{J}$): its row sums
#' are positive (`G05_rowsum_min`), and its rank, `r rk05`, equals that of
#' $\mathbf{f}$ on this data set, so every rank statement of this step about
#' $\mathbf{f}$ applies to `G_0.5` as measured here.
#' VanRaden's
#' $\mathbf{G}$ on the same hybrids has `sum(G)` and every row sum at numerical
#' zero, which *is* the centring, and its rank comes out exactly one below
#' $\mathrm{rank}(\mathbf{f})$ on this data set: one dimension is what centring
#' costs, and it is the only part of either deficiency that centring explains. The
#' other `r ctx$N - rkf` missing dimensions have a different cause entirely, and the
#' rest of this step is that cause.
#' :::
#' 
#' In a hybrid programme the deficiency is far worse than one zero eigenvalue, and
#' it is structural rather than numerical. A hybrid's marker row is the average of
#' its two parents' rows, so $\mathbf{X} = \tfrac12 \mathbf{B}\mathbf{G}^L$ with
#' $\mathbf{B}$ the $N \times L$ parent-usage incidence matrix (a 1 in the two
#' columns of its parents) and $\mathbf{G}^L$ the $L \times m$ line genotype
#' matrix coded 0/1 of @sec-notation (the `L / 2` object of `simulate_lines()`; the
#' superscript keeps it apart from the $\mathbf{G}_\bullet$ relationship matrices
#' of this chapter). With $\mathbf{J}_{r \times c}$ the $r \times c$ matrix of
#' ones, the hybrid coancestry matrix is a Gram matrix,
#' $\mathbf{f} = [\mathbf{X}, \mathbf{J}_{N \times m} - \mathbf{X}]\,
#' [\mathbf{X}, \mathbf{J}_{N \times m} - \mathbf{X}]'/m$, so its
#' column space is that of $[\mathbf{X}, \mathbf{J}_{N \times m} - \mathbf{X}]$. Every row of $\mathbf{B}$ has exactly two
#' 1s, so $\mathbf{B}\mathbf{1}_L = 2\,\mathbf{1}_N$: the constant vector already
#' lies in the column space of $\mathbf{B}$. Hence
#' $\mathbf{X} = \mathbf{B}\mathbf{G}^L/2$ and
#' $\mathbf{J}_{N \times m} - \mathbf{X} = \mathbf{B}(\mathbf{J}_{L \times m} - \mathbf{G}^L)/2$
#' both have their columns in that space, and so does $\mathbf{f}$. That is a
#' theorem, @eq-era-rank, for any selection and any line genotypes:
#' 
#' $$\mathrm{rank}(\mathbf{f}) \le \mathrm{rank}(\mathbf{B})$$ {#eq-era-rank}
#' 
#' The bound holds however many hybrids there are (and also $\le m + 1$, because every column of
#' $\mathbf{J} - \mathbf{X}$ is $\mathbf{1}_N$ minus a column of $\mathbf{X}$; that
#' second bound is not binding at this scale). The same argument covers `G_0.5`
#' $= \tfrac{8}{m}\mathbf{Z}_h\mathbf{Z}_h'$, since
#' $\mathbf{Z}_h = \mathbf{B}(\mathbf{G}^L - 0.5\,\mathbf{J}_{L \times m})/2$.
#' Whether the bound is attained depends on $\mathbf{G}^L$ and is a measurement.
#' Measured in @tbl-era-rank and @tbl-era-rank-check:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-rank
#| tbl-cap: "Rank of the hybrid coancestry matrix f and of the parent-usage incidence matrix B for five selections: the full factorial, one random 60-hybrid draw (seed 31), truncation, the max-diversity greedy (`w = 0`) and one random 20-hybrid draw (seed 32). lines_used: distinct parent lines in the selection; deficiency: n_sel - rank_f."
incidence <- function(idx, ctx) {
  B <- matrix(0, length(idx), ctx$n_lines)
  B[cbind(seq_along(idx), ctx$ped$a[idx])] <- 1
  B[cbind(seq_along(idx), ctx$ped$b[idx])] <- 1
  B
}
# A separate set from the `sels` of @sec-era-fhom: these vary n_sel, which is
# the axis the rank depends on. Named apart so neither chunk shadows the other.
# set.seed(31) reproduces `sels$random`; random_20 gets its own seed.
set.seed(31)
r60 <- sample.int(ctx$N, 60)
stopifnot(identical(r60, sels$random))
set.seed(32)
r20 <- sample.int(ctx$N, 20)
rk_sels <- list(full_factorial = seq_len(ctx$N),
                random_60      = r60,
                truncation_60  = sel_truncation(ctx, 60),
                max_div_60     = sel_greedy(ctx, 60, w = 0),
                random_20      = r20)
rk <- do.call(rbind, lapply(names(rk_sels), function(n) {
  i <- rk_sels[[n]]
  data.frame(selection = n, n_sel = length(i),
             lines_used = length(unique(c(ctx$ped$a[i], ctx$ped$b[i]))),
             rank_f = qr(ctx[["f"]][i, i])$rank,
             rank_incidence = qr(incidence(i, ctx))$rank)
}))
rk$deficiency <- rk$n_sel - rk$rank_f
fmt(rk)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-rank-check
#| tbl-cap: "Rank checks beyond the five selections of @tbl-era-rank. Over independent random 20-hybrid draws (seed 33; their number is given in the text): full_rank_share, share of draws with rank(f) = 20; equality_share, share with rank(f) = rank(B); min_rank_f, smallest rank(f). On the full factorial: rank_full_factorial, rank of f; n_lines, parent lines L; min_eigenvalue_f, smallest eigenvalue of f, a numerical zero. Three significant digits."
# The theorem (B 1 = 2 1, so col(f) lies in col(B)) and, separately, the equality,
# which is measured, not proved.
stopifnot(all(vapply(rk_sels, function(i) all(rowSums(incidence(i, ctx)) == 2), NA)),
          all(rk$rank_f <= rk$rank_incidence))
stopifnot(all(rk$rank_f == rk$rank_incidence))
# Full rank of a 20-hybrid subset is generic, not guaranteed: measured over
# n_draw independent random draws.
n_draw <- 1000
set.seed(33)
rk20 <- t(replicate(n_draw, {
  i <- sample.int(ctx$N, 20)
  c(rank_f = qr(ctx[["f"]][i, i])$rank, rank_B = qr(incidence(i, ctx))$rank)
}))
stopifnot(all(rk20[, "rank_f"] <= rk20[, "rank_B"]))
ev_min <- min(eigen(ctx[["f"]], symmetric = TRUE, only.values = TRUE)$values)
data.frame(value = formatC(c(
  full_rank_share     = mean(rk20[, "rank_f"] == 20),
  equality_share      = mean(rk20[, "rank_f"] == rk20[, "rank_B"]),
  min_rank_f          = min(rk20[, "rank_f"]),
  rank_full_factorial = rk$rank_f[1],
  n_lines             = ctx$n_lines,
  min_eigenvalue_f    = ev_min), digits = 3, format = "g"))

#' 
#' Result. In all five selections the rank of $\mathbf{f}$ equals the rank of the
#' parent-usage incidence matrix exactly. On the full factorial that is
#' `r rk$rank_f[1]` $= L - 1$ for `r ctx$n_lines` lines, against `r ctx$N` hybrids:
#' a deficiency of `r rk$deficiency[1]`, with a smallest eigenvalue at
#' `r fmt_sci(ev_min)` (a numerical zero; its digits depend on the basic linear algebra subprograms (BLAS) library). The `random_20` draw, which uses
#' `r rk$lines_used[rk$selection == "random_20"]` lines, is full rank. That is
#' generic, not guaranteed: over `r n_draw` independent random 20-hybrid draws
#' (seed 33) `r fmt(100 * mean(rk20[, "rank_f"] == 20), 1)`% are full rank, the
#' smallest rank is `r min(rk20[, "rank_f"])`, and
#' $\mathrm{rank}(\mathbf{f}) = \mathrm{rank}(\mathbf{B})$ in
#' `r fmt(100 * mean(rk20[, "rank_f"] == rk20[, "rank_B"]), 1)`% of them.
#' 
#' Interpretation. The deficiency is not a rounding artefact and does not shrink
#' with more markers; it is the factorial structure. $N$ hybrids built from $L$
#' lines live in an at most $L$-dimensional space, so any hybrid-level optimiser
#' that needs $\mathbf{f}^{-1}$ must regularise, and the amount of regularisation
#' required is predictable *before* any eigendecomposition: compute
#' $\mathrm{rank}(\mathbf{B})$, which costs one `qr()` on an $N \times L$ 0/1
#' matrix. Two statements are asserted in the chunk and they have different
#' standing. $\mathrm{rank}(\mathbf{f}) \le \mathrm{rank}(\mathbf{B})$ is the
#' theorem of @eq-era-rank, so $\mathrm{rank}(\mathbf{B})$ is a guaranteed upper bound on what
#' the inversion has to work with. The equality `rank_f == rank_incidence` is a
#' measurement -- five selections plus `r n_draw` random draws, at one scale and on
#' one draw of line genotypes -- and a set of lines whose genotypes are linearly
#' dependent would break it without breaking the theorem. The rank deficiency is also the
#' reason this book's selection machinery never inverts $\mathbf{f}$:
#' `metrics_cheap()` and the differential-evolution (DE) fitness only ever evaluate the quadratic form
#' $\mathbf{c}'\mathbf{f}\mathbf{c}$, which needs no inverse. The
#' quadratic-programming routes do need a definite matrix, and both
#' `optimal_contributions()` and `ocs_quadprog()` add `diag(1e-8, n)` for exactly
#' this reason -- about `r fmt(log10(1e-8 / abs(ev_min)), 0)` orders of magnitude above the
#' numerical zero reported in @tbl-era-rank-check (the figure moves with the BLAS),
#' and its effect on the optimum is not measured here. See @sec-ocs and @sec-g-singular.
#' 
#' **Call.** `qr()` on the usage incidence matrix, or on $\mathbf{f}$ restricted to
#' the candidate set; `eigen(..., only.values = TRUE)` for the spectrum if you want
#' the size of the numerical zero.
#' 
#' **Check.** `rank(f) < n_sel`, and how far below.
#' 
#' **Warning sign.** A quadratic-programming solver that returns without error but
#' with contributions concentrated on a handful of hybrids: a singular matrix makes
#' the objective flat along $N - \mathrm{rank}$ directions, and the solver will pick
#' a vertex.
#' 
#' **Threshold.** The added diagonal $\varepsilon$ must exceed the largest magnitude of
#' the numerically-zero eigenvalues, here about `r fmt_sci(abs(ev_min), 1)`, by
#' several orders of magnitude; $\varepsilon = 0.01$ on a matrix whose diagonal averages
#' `r fmt(mean(diag(ctx[["f"]])), 2)` is a perturbation of about
#' `r fmt(100 * 0.01 / mean(diag(ctx[["f"]])), 1)`% and must be documented as such,
#' because it changes the optimum.
#' 
#' ## What not to do
#' 
#' Four recommendations that do not need their own step. Each one is labelled with
#' what backs it, because they are not backed equally: one is measured in this
#' chapter, three are positions taken by @meuwissen2020 and carried forward here as
#' *their* argument, and none of the three has been tested on plant germplasm
#' anywhere in this book.
#' 
#' **Do not maximise marker heterozygosity as an objective.** *Measured here:*
#' raising heterozygosity on the monitored panel raises it far less at unmonitored
#' loci -- @sec-era-step5 measures a reversal of sign on `r sum(aud20[, "F_hom_audit"] > 0)` of 20 founder draws and a gap above
#' the noise of the split on all 20, under linkage equilibrium; the same step shows that
#' the criterion the plan maximised falls off the panel by a similar amount, so that
#' reading is the optimism of a maximised criterion as much as a property of the
#' homozygosity lens. *Their argument, not measured here:* doing so also
#' raises IBD-based inbreeding, because "changes in allele frequency result from
#' multiple copies of a subset of base generation alleles, so increasing frequency
#' is promoting IBD based inbreeding" [@meuwissen2020, Discussion, Management of
#' Diversity]. No relationship matrix this book puts into an optimiser is
#' IBD-based -- every one of them is identity-by-state -- so that half is a reason to distrust the objective, not a
#' result reproduced here.
#' 
#' **Region-specific diversity targets rarely earn their complexity.** *Their
#' argument.* @meuwissen2020 give two grounds in the same paragraph: that causative
#' alleles of quantitative traits are quite evenly distributed across the genome
#' (their Discussion, citing @wood2014 on human stature -- an observation
#' about one species and one trait, not about maize), and that "what happens in a
#' sample of loci does not necessarily predict what happens at loci outside that
#' subset", which is the claim @sec-era-step5 does test, at the marker level. They
#' name the major histocompatibility complex as the case that *does* earn a
#' constraint of its own; the plant analogue offered here is R-gene-type resistance
#' loci, where allelic diversity has direct and known value. That analogy is
#' offered as such, and nothing in this book measures it.
#' 
#' **Deleterious recessives are a load problem, not a diversity problem.** *Their
#' judgement:* for regions carrying known recessive defects, "direct inclusion of
#' the known defects in the breeding goal seems more effective in controlling their
#' frequencies" than prioritising the region for diversity management
#' [@meuwissen2020, Discussion]. Neither they nor this book compare the two
#' routes quantitatively, so read it as the expectation of the authors of the
#' scheme, not as a measured efficiency. In a hybrid programme there is a second
#' and independent reason, which follows from A1 and A2 rather than from anyone's
#' judgement: a recessive carried at low frequency in pool A is masked in every
#' $A \times B$ hybrid unless pool B carries it too, so the load is expressed in
#' the crossing block and in the DH induction, not in the product.
#' 
#' **In a pure conservation scheme the problem is expected to be *worse*, not
#' better.** *Their expectation, stated as one:* "the potential covariance between
#' the change in allele frequency and the initial frequency is expected to
#' increase, since the inbreeding management term is more important in pure
#' conservation schemes" [@meuwissen2020, Discussion], which is why they argue the
#' IBD recommendation is stronger there. Their only arm without directional
#' selection, `G_VR2(~,M)` with random GEBVs, still maximises an index, so no pure
#' conservation scheme was run to test it; the sign of the mechanism is
#' nevertheless the same algebra as the rest of this chapter -- a constraint that is the
#' only thing moving frequencies is a constraint that generates the whole
#' covariance.
#' 
#' ## Limits of the animal-to-plant transposition {#sec-era-transposition}
#' 
#' @tbl-era-transposition sets each assumption of the simulation of @meuwissen2020
#' against the situation in a hybrid crop programme.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-era-transposition
#| tbl-cap: "Assumptions of the simulation of @meuwissen2020 (left) and the corresponding situation in a two-pool hybrid crop programme (right). The Ne_parents values in the fourth row are computed in @sec-era-step6 (@tbl-era-pools-usage) at the book's teaching scale."
#| echo: false
knitr::kable(data.frame(
  `Assumption in the paper` = c(
    "discrete generations, two sexes, one contribution per individual",
    "reliable, deep pedigree",
    "base = simulated founder population at mutation-drift equilibrium",
    "target Ne = 100 over 20 generations",
    "one population, one target",
    "heterozygosity is always desirable"),
  `Situation in a hybrid crop programme` = c(
    "same line reused for years, cloning of parents through DH maintenance, overlapping cycles, one line used in dozens of crosses",
    "recycling pedigree usually complete inside the programme, absent for introduced germplasm and genebank accessions",
    "base is an administrative choice (cycle 0) with pre-existing heterotic structure already in it",
    sprintf("shorter cycles with genomic selection; this book measures no commercial elite Ne, but @sec-era-step6's own teaching-scale example shows Ne_parents falling well below the pool size under plain truncation (%.1f to %.1f)", pr["random", "Ne_parents"], pr["truncation", "Ne_parents"]),
    "two heterotic pools with opposite-signed constraints, several target environments",
    "desirable in the product, undesirable in the parents, irrelevant at the individual level once lines are fixed -- and in none of the three cases is it what F_hom measures, which is merged-pool gene diversity (@sec-era-fhom)"),
  check.names = FALSE))

#' 
#' None of this invalidates the central conclusion. It is an **algebraic** property
#' of the optimiser, not a biological property of the species. What it changes is
#' *which matrix is practicable*, and -- for a two-pool programme -- that one global
#' constraint is never enough.
#' 
#' ## Operational checklist
#' 
#' The protocol of @sec-era-protocol, in one column (@tbl-era-checklist), with the step that implements each item. This
#' checklist is keyed to the steps of this chapter and owns the items that have a
#' step here (the audit, the rank check, $\Delta F = 1 - e^{\text{slope}}$); the
#' end-of-book checklist of @sec-case-study repeats the items that apply to a whole
#' case study and owns the ones that need its data (for instance the status number
#' and allelic richness).
#' 
#' | Check | Step |
#' |---|---|
#' | Is the base $p_0$ frozen at the founding cycle, and documented? | @sec-era-step1 |
#' | Is the hybrid-level base the balanced average of the two pool bases? | @sec-era-step1 |
#' | Are `F_hom` and `F_drift` computed **separately** and reported together? | @sec-era-step2 |
#' | Is it recorded that `F_hom` is merged-pool gene diversity and **not** F1 heterozygosity, with $GD_{BS}$ reported next to it? | @sec-era-fhom |
#' | Is every single-cycle value compared with a **resampled** null rather than with one random draw? | @sec-era-step2 |
#' | Is the sign of `F_hom` preserved rather than clamped? | @sec-era-step2 |
#' | Is `cov_diag` reported as a diagnostic, with its sign? | @sec-era-step3 |
#' | Is $\log(1 - F)$ regressed on cycle, with $R^2$ shown, for both lenses? | @sec-era-step4 |
#' | Is $\Delta F$ read as $1 - e^{\text{slope}}$ rather than $-\text{slope}$? | @sec-era-step4 |
#' | Is there a panel of loci **not used in management**, for audit? | @sec-era-step5 |
#' | Are $\theta_A$ and $\theta_B$ reported separately, never only $F_{ST}$? | @sec-era-step6 |
#' | Is the number of parent lines used per pool biologically plausible? | @sec-era-step6 |
#' | Is $F_{ST}$ (here $GD_{BS}/GD_T$) kept from being maximised, with $GD_{BS}$ and $GD_T$ reported beside it (no lower edge or width of a band is established in this book)? | @sec-era-step6 |
#' | Is the matrix's rank checked before any inversion, and the added ridge $\varepsilon$ documented? | @sec-era-step7 |
#' | Is it recorded that none of the one-locus metrics of this chapter tracks additive genetic variance (a limit of this protocol, not one of its steps)? | @sec-response |
#' | Where possible, is an IBD alternative compared in parallel? | @sec-era-transposition |
#' 
#' : Operational checklist of the monitoring protocol: one check per row and the step of @sec-era-protocol, or the section, that implements it. {#tbl-era-checklist}
