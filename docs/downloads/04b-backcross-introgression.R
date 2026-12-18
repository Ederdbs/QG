#' # Introgressing several genes by backcrossing {#sec-backcross}
#' 
# 04b-backcross-introgression -- standalone script of the chapter 04b-backcross-introgression.qmd
# Book: https://ederdbs.github.io/QG/04b-backcross-introgression.html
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
mb_sz    <- read.csv(book_data("mabc_analytical_sizing.csv"))
mb_uni   <- read.csv(book_data("mabc_uniform.csv"))
mb_alloc <- read.csv(book_data("mabc_allocation.csv"))
mb_f2    <- read.csv(book_data("mabc_bcnf2.csv"))
mb_idx   <- read.csv(book_data("mabc_index_comparison.csv"))
mb_re    <- read.csv(book_data("mabc_allocation_recheck.csv"))

# The run these tables come from. Results in the prose are computed from the
# tables or from package functions -- see the note on hard-coded numbers at the end.
MB <- list(n_bc = 3, s = 0.60, P = 0.95, ibd_target = 0.90,
           drag_per_gene = 30, flank_cM = 5, n_keep = 3)
# mabc_allocation.csv has no replicate or s column: these are the driver's
# alloc_rep and alloc_s (inst/scripts/run_mabc.R, DEFAULT_OPT)
MB_alloc <- list(n_rep = 40, s = 0.60)
# MB restates the design inputs of the package: the chunks below read mabc_opt,
# the prose and captions read MB, so assert that they are one set of numbers
stopifnot(MB$n_bc == mabc_opt$n_bc, MB$ibd_target == mabc_opt$target_ibd,
          MB$drag_per_gene == mabc_opt$drag_per_gene, MB$flank_cM == mabc_opt$flank_cM,
          MB$P == mabc_opt$P_crit, MB$n_keep == mabc_opt$n_keep_f2,
          mabc_opt$spacing_cM == MB$flank_cM)
# mabc_bcnf2.csv has no replicate column either: run_f2_scan() in
# inst/scripts/run_mabc.R draws 250 replicates per point, 80 above 500 plants.
# The CSV cannot identify the count, only check it: every p_ok must be a
# multiple of 1/n_rep for the count assigned to its row.
MB_f2 <- list(n_rep = 250, n_rep_large = 80, n_large = 500)
f2_rep <- ifelse(mb_f2$n_f2 > MB_f2$n_large, MB_f2$n_rep_large, MB_f2$n_rep)
stopifnot(all(abs(f2_rep * mb_f2$p_ok - round(f2_rep * mb_f2$p_ok)) < 1e-9))

# rec_drag, four genes, BC3, s = 0.60 in the uniform scan (used in several places)
u4 <- mb_uni[mb_uni$strategy == mabc_opt$main_strategy & mb_uni$s == MB$s &
               mb_uni$gen == MB$n_bc & mb_uni$genes == 4, ]

# Figure alt text of fig-bc-sizing (computed, so it cannot drift from the table)
alt_siz <- sprintf("Grouped bar chart on a log scale of plants or lines required for one to four target genes, four bars per group: backcross foreground, backcross foreground plus recombinant, BC3F2 selfing and doubled haploids; selfing reaches %d plants at four genes against %d doubled-haploid lines", mb_sz$n_F2_3plants[4], mb_sz$n_DH_3lines[4])

# Figure captions (computed; a YAML scalar cannot hold them inline)
cap_idx <- sprintf("Paired comparison (common random numbers, %d replicates per cell, s = %.2f, uniform schedule of N plants per backcross) of the background-priority index (rec_bg) against the drag-priority index (rec_drag). Points are the proportion of replicates meeting the criterion; bars are Clopper-Pearson 95%% intervals. The criterion is pooled drag (the union of the donor segments over the k targets) <= %d x k cM, that is a mean of %d cM per gene, AND IBD >= %.2f at BC%d; one gene may exceed %d cM. Dotted line: %.2f.", unique(mb_idx$n_rep), unique(mb_idx$s), MB$drag_per_gene, MB$drag_per_gene, MB$ibd_target, MB$n_bc, MB$drag_per_gene, MB$P)
cap_alloc <- sprintf("Background-priority index (rec_bg), s = %.2f, %d replicates per schedule. P(criterion met) against the share of the total budget spent on BC1 + BC2, for 1 and 3 genes. Faint points: individual schedules (a binomial proportion over %d replicates, s.e. up to %.3f); lines: mean over schedules within a total-budget bin and a 0.1-wide share bin. Not evidence under the drag-priority index; the schedules are compared under it in @tbl-bc-recheck.", MB_alloc$s, MB_alloc$n_rep, MB_alloc$n_rep, sqrt(0.25 / MB_alloc$n_rep))
cap_fg <- sprintf("Foreground sizing: per-plant probability q = (1/2)^k that a backcross plant carries the donor allele at all k unlinked targets, and the smallest number of plants per backcross generation (n_BC_per_gen) giving at least one such plant with probability %.2f. Exact, from n_for_count(); no simulation and no selection index involved.", MB$P)
cap_fix <- sprintf("Fixation: per-plant probability q of being homozygous for the donor allele at all k targets, and the number of BC3F2 plants (selfing) or DH lines needed for at least %d such individuals with probability P = %.2f. Exact cumulative binomial (mabc_analytical_sizing.csv), assuming independent targets and no segregation distortion; no simulation, no replicates, and no dependence on the selection index.", MB$n_keep, MB$P)
cap_recheck <- sprintf("%d plants, %d genes, s = %.2f, %d replicates per schedule, one row per index and schedule: background-priority (rec_bg) and drag-priority (rec_drag). drag: mean linkage drag at BC%d; P(lost): proportion of replicates in which a target was lost; P(both): proportion meeting drag and IBD criteria, with Clopper-Pearson 95%% interval [P(both) lo, P(both) hi].",
    unique(mb_re$total), unique(mb_re$k), unique(mb_re$s), unique(mb_re$n_rep), MB$n_bc)
cap_f2 <- sprintf("Fixation by selfing: probability of at least %d BC3F2 plants homozygous for the donor allele at all k targets, against the number of BC3F2 plants genotyped (log scale), k = 1 to 4. Points: simulation (mabc_bcnf2.csv), each a proportion over %d replicates (%d above %d plants; the replicate counts are stated in @sec-bc-running), s.e. at most %.3f; no interval is drawn. The success criterion involves the targets only, so it does not depend on the selection index (rec_bg or rec_drag). Dashed: the cumulative binomial with q = (1/4)^k. Dotted line: P = %.2f. Each extra gene multiplies the BC3F2 requirement in the legend by %s.", MB$n_keep, MB_f2$n_rep, MB_f2$n_rep_large, MB_f2$n_large, sqrt(0.25 / MB_f2$n_rep_large), MB$P, paste(fmt(exp(diff(log(mb_sz$n_F2_3plants))), 2), collapse = ", "))
cap_pol <- local({u <- mb_uni[mb_uni$s == MB$s & mb_uni$gen == MB$n_bc & mb_uni$genes %in% c(1, 3), ]; sprintf("Mean total linkage drag at BC%d (left, cM) and the proportion of replicates with pooled drag at or below the ceiling of %d x k cM (right; drag only, not the joint drag-and-IBD criterion; k = 1 and 3) under the four policies of @tbl-bc-policies, including the background-priority (rec_bg) and drag-priority (rec_drag) indices, against plants per generation in a uniform schedule, s = %.2f (the image labels the x axis 'balanced schedule': balanced = uniform). Solid lines: 1 gene; dashed: 3 genes. %d-%d replicates per point (mabc_uniform.csv); no dispersion is shown. Dotted line: %.2f. In the simulator the drag of every plant is read from its whole target-chromosome haplotype without error.", MB$n_bc, MB$drag_per_gene, MB$s, min(u$n_rep), max(u$n_rep), MB$P)})
cap_siz <- sprintf("Analytical sizing by stage and number of target genes k, log scale, P = %.2f: exact cumulative binomial (mabc_analytical_sizing.csv), no simulation and no selection index involved. Light blue: backcross plants for one foreground-positive plant, q = (1/2)^k. Dark blue: backcross plants for one foreground-positive plant that is also recombinant in a %d cM flanking interval. Red: BC3F2 plants for %d homozygotes at all k targets by selfing, q = (1/4)^k. Green: DH lines for %d such lines, q = (1/2)^k. Bar labels give the counts. In the image the red group is labelled 'BCnF2 selfing' (here n = 3, BC3F2) and the groups '1 gene(s)' to '4 gene(s)' (k = 1 to 4).", MB$P, MB$flank_cM, MB$n_keep, MB$n_keep)

#' 
#' @sec-sizing asked what a segregating population has to be sized for, and
#' @tbl-sizing-saturation lists four objectives: the diversity retained $D$ (not
#' the donor dosage $D$ used from @sec-bc-model on), the worst region of the
#' genome, $\min(p, 1-p)$, the precision of the panel's $\hat p$, and the recovery
#' of a P2 homozygote at $k$ unlinked loci (@eq-sizing-n95). Only the recovery
#' rows carry a plants-needed figure there; @sec-sizing does not rank the other
#' three against it. The first three ask how much of the cross is sampled. @sec-bc-fixation asks the fourth kind of question
#' (a homozygote at $k$ unlinked loci, here from a BC3 and not from an F2 to F4
#' population), and the rest of the chapter is the mirror image of the first
#' three. A donor line carries $k$ genes worth having and an elite line carries everything
#' else worth having, and the job is to move the $k$ genes across while
#' **throwing the rest of the donor away**. Here donor genome is contamination, and
#' the only diversity that is wanted is the $k$ target loci themselves.
#' 
#' **Where this chapter stands.** @sec-sizing placed donor introgression outside
#' the programme of A1--A8 (@sec-era-programme, @sec-hp-cycle) and promised to treat
#' it on its own terms; this is that treatment. Conversion is not one of the four
#' stages S1--S4 of @tbl-hp-stages: it is a pre-breeding operation that produces one
#' line, and the stages select among lines that already exist. Of the assumptions,
#' A2 holds of the recurrent parent, which is fully inbred, and of the converted line
#' when it is fixed by doubled haploids (DH); the selfing arm of @fig-bc-flow stops
#' at BC3F3, and selfing to a finite generation leaves residual heterozygosity
#' (@sec-sizing, SA7: $H = 0.125$ at F4), so for that arm A2 holds only after
#' further selfing, which this chapter does not size. The BC1--BC3
#' populations in between are not fixed, being heterozygous at the target loci. A3 does not hold: the donor is outside the
#' recurrent pool, so a converted line is not germplasm recycled within its own
#' pool; whether it enters the candidate set of the later selection chapters (@sec-ocs, @sec-combinatorial) is a decision,
#' taken in @sec-bc-connects. A5 (independent markers) is dropped in the main body,
#' where the markers lie on a genetic map with linkage, which is the point of the
#' chapter, and used in @sec-bc-connects, where markers are independent. A7 (no
#' dominance enters $\theta$) is used only in @sec-bc-connects, on the book's
#' inbred 0/1 coding. A1, A4 and A6 are not used anywhere in the chapter (no
#' heterotic pools, cycles or frozen frequency base). A8, the teaching scale, is not
#' used in the main body, which simulates no panel; @sec-bc-connects simulates 8
#' conversions and 40 elite lines at 2000 markers.
#' 
#' The operation is marker-assisted backcrossing (MABC). The numbers below come
#' from a simulator of it: a marker grid at 5 cM on ten maize chromosomes
#' (`r sum(maize_chr_len)` cM), one selected plant advanced per generation, $k = 1$ to $4$ recessive
#' targets from a single donor, on four different chromosomes, carried to the third backcross generation, BC`r MB$n_bc`.
#' The engine and the selection index are `R/08_mabc.R`; the experiment driver
#' `inst/scripts/run_mabc.R` writes tables of the shape of the six cached
#' `mabc_*.csv` files, but not every cached copy was written by its current
#' version; @sec-bc-running states which run produced each one and how to re-run it.
#' 
#' ## The operation, in one diagram
#' 
#' Before any sizing question can be asked, the crossing operations have to be
#' unambiguous -- which plant is pollinated by which, and what is genotyped at each
#' step (@fig-bc-flow).
#' 
## -----------------------------------------------------------------------------
#| label: fig-bc-flow
#| echo: false
#| fig-width: 6.5
#| fig-height: 7.2
#| fig-cap: "The marker-assisted backcrossing (MABC) operation for k target genes from one donor, schematic (no data). Left column: the cross made in each generation. Right column: what is genotyped and selected on, and the population size that criterion demands. The recurrent parent E re-enters at every backcross; the fork at the bottom is the fixation step, where doubled haploids and selfing differ by more than an order of magnitude in plants required at four genes. Selection at BC3 is shown as under the drag-priority index (rec_drag); the expected identity-by-descent (IBD) annotation is for s = 0.60."
#| fig-alt: "Flow diagram of marker-assisted backcrossing: donor D crossed to elite E gives the F1, which is backcrossed to E three times (BC1 to BC3) with the selection criterion noted at each step, then forks into selfing (BC3F2, BC3F3) or doubled haploids, both ending in a converted elite line"
# Drawn at fig-width 6.5 in = the Typst text width, so cex * 12 pt is the printed size.
box <- function(x, y, w, h, lab, fill = "white", border = "grey25", cex = 0.72,
                font = 1) {
  rect(x - w/2, y - h/2, x + w/2, y + h/2, col = fill, border = border, lwd = 1.4)
  text(x, y, lab, cex = cex, font = font)
}
arr <- function(x0, y0, x1, y1, lty = 1, col = "grey25")
  arrows(x0, y0, x1, y1, length = 0.07, lwd = 1.5, lty = lty, col = col)
note <- function(y, txt, col = "grey20")
  text(7.65, y, txt, pos = 4, cex = 0.7, col = col, xpd = NA)

op <- par(mar = c(0.2, 0.2, 0.2, 0.2))
plot(NA, xlim = c(0, 13.2), ylim = c(0, 10.4), axes = FALSE, xlab = "", ylab = "")

elite <- "#1f5f8b"; donor <- "#c0392b"; dh <- "#2e7d32"

# --- parents ---------------------------------------------------------------
box(2.0, 9.65, 3.6, 0.9, "Donor D\nk target alleles,\ncoupling phase",
    fill = "#fdecea", border = donor)
box(6.0, 9.65, 3.0, 0.9, "Elite E (recurrent)\nfully inbred", fill = "#e8f1f8",
    border = elite)

# --- the recurrent-parent recycle line -------------------------------------
segments(6.0, 9.2, 6.0, 8.85, col = elite, lwd = 1.5)
segments(6.0, 8.85, 6.75, 8.85, col = elite, lwd = 1.5)
segments(6.75, 8.85, 6.75, 4.4, col = elite, lwd = 1.5, lty = 2)

# --- the backcross column --------------------------------------------------
ys <- c(F1 = 8.3, BC1 = 7.0, BC2 = 5.7, BC3 = 4.4)
labs <- c(F1 = "F1\n100% heterozygous\nat targets",
          BC1 = "BC1", BC2 = "BC2", BC3 = "BC3")
arr(2.2, 9.2, 3.6, 8.75)
arr(6.0, 9.2, 4.6, 8.75)
for (i in seq_along(ys)) {
  box(4.1, ys[i], 3.4, 0.8, labs[i], fill = "grey97",
      font = if (i == 1) 1 else 2)
  if (i > 1) {
    arr(4.1, ys[i-1] - 0.4, 4.1, ys[i] + 0.4)
    segments(6.75, ys[i], 6.0, ys[i], col = elite, lwd = 1.5, lty = 2)
    arrows(6.0, ys[i], 5.8, ys[i], length = 0.06, lwd = 1.5, col = elite)
    text(6.3, ys[i] + 0.22, "x E", cex = 0.7, col = elite)
  }
}

# --- the fixation fork -----------------------------------------------------
arr(4.1, 4.0, 2.6, 3.4); arr(4.1, 4.0, 5.6, 3.4)
box(2.0, 3.0, 3.6, 0.8, "BC3F1 selfed\n-> BC3F2", fill = "grey97")
box(5.8, 3.0, 3.4, 0.8, "BC3F1 gametes\n-> doubled\nhaploids", fill = "#eaf3ea",
    border = dh)
arr(2.0, 2.6, 2.0, 2.0); arr(5.8, 2.6, 5.8, 2.0)
box(2.0, 1.6, 3.6, 0.8, "BC3F3\nphenotypic\nconfirmation", fill = "white")
box(5.8, 1.6, 3.4, 0.8, "DH lines\nhomozygous\neverywhere", fill = "white",
    border = dh)
arr(2.0, 1.2, 3.4, 0.75); arr(5.8, 1.2, 4.8, 0.75)
box(4.1, 0.42, 6.2, 0.62, "Converted elite line: k targets fixed",
    fill = "#eef4ea", border = dh, cex = 0.78, font = 2)

# --- the annotation column -------------------------------------------------
segments(7.55, 0.1, 7.55, 10.1, col = "grey85", lwd = 1)
note(8.4, "Every target heterozygous.\nNothing to select yet.")
note(7.15, paste0("Foreground: keep plants heterozygous\nat all k targets, q = (1/2)^k.",
                  "\nRecombinant: genotype the flanking\nmarkers at +/- ", MB$flank_cM,
                  " cM and keep\nthe crossovers."))
note(5.65, "Same two criteria. Background donor\ncontent is already halving on its\nown -- do not spend the index on it.")
note(4.05, paste0("Foreground, then MINIMUM LINKAGE\nDRAG, background only as a tie-break.\nExpected IBD with E, before\nconditioning on the targets, is ~",
                  fmt(expected_ibd(MB$n_bc, MB$s), 3),
                  "\nwith no background selection at all."))
note(2.75, "Fixation. Selfing needs a homozygote\nat all k targets: q = (1/4)^k.")
note(2.15, "DH: one gamete, q = (1/2)^k.", col = dh)
note(1.2, "A recessive endosperm phenotype is read\nonly on a selfed ear, one generation\nafter the genotype (see Assumptions).")
par(op)

#' 
#' Two features of that diagram do all the work in the rest of the chapter. The
#' recurrent parent re-enters at every backcross, so donor content halves every
#' generation *whether or not anyone selects for it*; and the fork at the bottom is
#' where the plant numbers explode, because fixation asks for a homozygote and
#' backcrossing never does.
#' 
#' ## The model {#sec-bc-model}
#' 
#' **Two states, one haplotype.** The recurrent parent is a fully homozygous
#' inbred, so the gamete it contributes is invariant and only the donor-derived
#' haplotype has to be tracked: a binary vector over
#' `r build_map(maize_chr_len, spacing_cM = 5)$m` markers. Meiosis is a
#' per-interval Bernoulli switch with the map function of @haldane1919 (his eq. 3,
#' p. 304, with $x$ in morgans; the same formula as SA4 of @sec-sizing),
#' 
#' $$
#' r = \tfrac{1}{2}\bigl(1 - e^{-2d/100}\bigr),
#' $$ {#eq-bc-haldane}
#' 
#' where $d$ is the length in cM of the marker interval ($x = d/100$) and $r$ its
#' recombination fraction, checked below against the package's `haldane_r()`. The chain of switches is exact for the *marker chain* precisely
#' because Haldane is memoryless; it is not exact for the chromosome, for two
#' reasons stated at the limit in @sec-bc-assumptions. A switch is recorded only as
#' a change between adjacent markers, so two crossovers inside one 5 cM interval
#' cancel and are not counted (@sec-sizing-verify measured the same bias in junction counts of simulated
#' lines at 2 cM and 1 cM spacing, reduced but not removed at 1 cM; it was not
#' measured here, at 5 cM, on drag, and its direction for drag is not shown). And linkage drag is measured in whole marker cells
#' (`drag_total()` sums interval edges), so it has a floor of one cell, 5 cM, per
#' target and takes values on a 5 cM lattice; the pooled ceiling of
#' $`r MB$drag_per_gene`\,k$ cM defined in @sec-bc-criteria is
#' `r MB$drag_per_gene / mabc_opt$spacing_cM` cells per gene.
#' 
## -----------------------------------------------------------------------------
d_chk <- c(1, 5, 20, 50)
stopifnot(isTRUE(all.equal(haldane_r(d_chk), 0.5 * (1 - exp(-2 * d_chk / 100)))),
          haldane_r(1e6) == 0.5)

#' 
#' **Donor dosage and identity by descent (IBD) are different quantities.** Donor and elite already share
#' a fraction $s$ of the genome by descent -- they are both maize, and often both
#' from the same heterotic group. Donor genome inside a shared tract costs nothing.
#' So with $D$ the donor dosage,
#' 
#' $$
#' \text{IBD}_E = 1 - (1 - s)\,D, \qquad \text{IBD}_E + \text{donor-specific} = 1 .
#' $$ {#eq-bc-ibd}
#' 
#' The second identity of @eq-bc-ibd holds exactly in the simulator for every plant. The first
#' holds in expectation only: the shared fraction is a realised draw of windows,
#' not a per-plant rate, and the target windows are forced to be non-shared, so a
#' plant's realised IBD scatters around $1 - (1-s)D$. The test battery asserts the
#' second with `expect_equal()` at its default tolerance (about 1.5e-8, not bitwise
#' equality) and the first with a tolerance of 0.02, at one seed (15)
#' (`tests/testthat/test-mabc.R`). Everything below uses $s = `r MB$s`$.
#' 
#' **How the shared mask and the targets are set.** `make_shared_ibd()` alternates
#' shared and non-shared blocks along each chromosome with exponential lengths (mean
#' 25 cM for shared blocks, $25(1-s)/s$ cM for non-shared ones), forces a window of
#' $\pm 10$ cM around each target to non-shared, and returns the first draw whose
#' marker-weighted shared fraction is within 0.01 of $s$ (otherwise the closest of
#' 300 draws). The $k = 1$ to $4$ targets are the first $k$ rows of one fixed table,
#' `maize_targets` (sh2 on chromosome 3 at 150 cM, o2 on 7 at 30 cM, wx1 on 9 at 60
#' cM, bt2 on 4 at 120 cM), so a change in $k$ is also a change in the positions
#' targeted; the effect of position at fixed $k$ was not measured.
#' 
#' **Coupling phase.** All $k$ targets come from one donor, on the same haplotype.
#' Two consequences, and the second is easy to get wrong. Linked targets travel
#' *together*, so linkage drag is the **union** of the donor segments, not their
#' sum. And conditional on both flanking targets being donor-derived, an *even*
#' number of crossovers is forced in the interval between them, so the probability
#' that they sit in one continuous donor segment is not $e^{-L}$ but
#' 
#' $$
#' P_{\text{same}} = \frac{e^{-L}}{\bigl(1 + e^{-2L}\bigr)/2},
#' \qquad L = d/100 \text{ Morgans}.
#' $$ {#eq-bc-psame}
#' 
#' Here $d$ is the distance in cM between the two targets, not the marker interval
#' of @eq-bc-haldane. In the runs of this chapter every target sits on a different
#' chromosome, so @eq-bc-psame and the union of donor segments apply to linked
#' targets only, a case no reported number of this chapter contains; it is stated because the
#' engine handles it.
#' 
#' @tbl-bc-psame evaluates @eq-bc-psame at three distances, and the chunk
#' asserts that `p_same_segment()` equals it.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-psame
#| tbl-cap: "Probability that two donor-derived targets sit in one continuous donor segment, against the distance d between them in cM (L = d/100 Morgans): the unconditional value exp(-L) and the value conditional on both targets being donor-derived, P_same of @eq-bc-psame, from p_same_segment(). Exact, no simulation."
L <- c(20, 60, 400) / 100
stopifnot(isTRUE(all.equal(p_same_segment(100 * L),
                           exp(-L) / ((1 + exp(-2 * L)) / 2))))
knitr::kable(data.frame(d_cM = 100 * L, `exp(-L)` = exp(-L),
                        P_same = p_same_segment(100 * L), check.names = FALSE),
             row.names = FALSE, digits = 3)

#' 
#' At 20 cM @eq-bc-psame gives `r fmt(p_same_segment(20), 2)` against a naive
#' `r fmt(exp(-20 / 100), 2)`.
#' 
#' ::: {.callout-warning}
#' ## If the alleles come from different donors, none of this applies
#' 
#' Coupling phase is an assumption, not a convenience. Two linked targets in
#' repulsion, from two donors, cannot both be recovered without a recombinant in
#' the interval, and the cost explodes. That programme needs an intercross between
#' the donors before any backcrossing starts, and this model does not describe it.
#' :::
#' 
#' ## Three criteria; at $s = 0.60$, under `rec_drag`, one of them binds {#sec-bc-criteria}
#' 
#' This chapter judges a conversion at BC3 by three success conditions, its own
#' decomposition of the problem and not a cited standard: do not lose the genes,
#' recover the recurrent parent, and do not drag a chunk of donor chromosome along
#' with each target. They are not equal in cost, and which one binds depends on $s$
#' and, as @sec-bc-index shows, on the selection index: this section states the result at $s = `r MB$s`$, the
#' value of the whole chapter, and measures the case $s = 0$ at the end of it
#' (@tbl-bc-s0).
#' 
#' **Not losing the genes** is exact and cheap. A backcross plant receives the
#' donor allele at each target from its heterozygous parent with probability 1/2
#' (Mendelian segregation), independently across targets because the $k$ targets
#' sit on different chromosomes, so it is foreground-positive with probability
#' $q = (1/2)^k$ and $n$ plants fail with probability $(1-q)^n$ (@tbl-bc-foreground):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-foreground
#| tbl-cap: !expr cap_fg
n_fg <- vapply(mb_sz$q_foreground, n_for_count, integer(1))
# smallest n with P(no foreground-positive plant) = (1 - q)^n <= 1 - 0.95
stopifnot(isTRUE(all.equal(mb_sz$q_foreground, 0.5^mb_sz$genes)),
          (1 - mb_sz$q_foreground)^n_fg <= 0.05,
          (1 - mb_sz$q_foreground)^(n_fg - 1) > 0.05)
knitr::kable(data.frame(genes = mb_sz$genes, q = mb_sz$q_foreground, n_BC_per_gen = n_fg),
  row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| include: false
q4 <- 0.5^4
n_gen4 <- n_for_count(q4, 1, MB$P)                       # one generation
n_prog4 <- n_for_count(q4, 1, MB$P^(1 / MB$n_bc))        # three generations
surv47 <- (1 - (1 - q4)^n_gen4)^MB$n_bc
stopifnot(n_gen4 == max(n_fg),
          (1 - (1 - q4)^n_prog4)^MB$n_bc >= MB$P,
          (1 - (1 - q4)^(n_prog4 - 1))^MB$n_bc < MB$P,
          all(c(40, 60) %in% u4$N))

#' 
#' At four genes the figure of @tbl-bc-foreground is
#' `r n_gen4` plants *per generation*, and a per-generation figure is not the
#' programme's. A lineage is lost when any one of the `r MB$n_bc` backcrosses has no
#' foreground-positive plant, so with `r n_gen4` plants in every generation it
#' survives with probability $(1 - (1-q)^{`r n_gen4`})^{`r MB$n_bc`} =
#' `r fmt(surv47, 3)`$, and holding the whole lineage at $`r MB$P`$ takes
#' `r n_prog4` plants per generation (each generation at $`r MB$P`^{1/`r MB$n_bc`}$).
#' The uniform scan under `rec_drag` at $s = `r MB$s`$ gives the same picture: the
#' proportion of replicates that lost a target at four genes is
#' `r fmt(u4$p_lost[u4$N == 40], 3)` at 40 plants per generation
#' (`r u4$n_rep[u4$N == 40]` replicates) and `r fmt(u4$p_lost[u4$N == 60], 3)` at 60
#' (`r u4$n_rep[u4$N == 60]` replicates). These figures assume independent
#' segregation of the targets (different chromosomes) and independent generations.
#' Foreground failure is cheap to avoid, a few tens of plants per generation at four
#' genes, and it is not zero.
#' 
#' **Recovering the elite does not bind by BC3 at $s = `r MB$s`$ in this model.** The F1 carries donor dosage 1/2, and
#' each backcross to the recurrent parent halves the expected donor content of an
#' unselected plant, so with no background selection at all the expected donor
#' dosage after `r MB$n_bc` backcrosses is $(1/2)^{`r MB$n_bc + 1`}
#' = `r fmt(0.5^(MB$n_bc + 1), 4)`$, and
#' 
#' $$
#' \text{IBD}_E = 1 - (1 - s)\,(1/2)^{`r MB$n_bc + 1`} = `r fmt(expected_ibd(MB$n_bc, MB$s), 3)`
#' $$
#' 
#' at $s = `r MB$s`$. This is the expectation for a plant on which no selection has
#' acted. Foreground selection conditions on the $k$ targets being donor-derived,
#' so the donor segments attached to them are retained and the realised dosage is
#' higher: under the drag-priority index (`rec_drag`, defined in @sec-bc-index) the
#' mean simulated IBD at BC`r MB$n_bc` with four genes, over the replicates that
#' kept all targets, ranges from
#' `r fmt(min(u4$ibd), 3)` to `r fmt(max(u4$ibd), 3)`
#' across the population sizes of the scan (@tbl-bc-ibd). The mean is conditional:
#' at the smallest size, `r min(u4$N)` plants, a proportion
#' `r fmt(u4$p_lost[which.min(u4$N)], 3)` of replicates lost a target and is not in
#' it. At $s = `r MB$s`$ the mean lies above the 90% target with a margin: by the
#' expectation form of @eq-bc-ibd, $\text{IBD}_E \ge `r MB$ibd_target`$ whenever the
#' dosage is $D \le `r fmt((1 - MB$ibd_target) / (1 - MB$s), 2)`$. That identity holds
#' in expectation and not for a realised plant (the realised shared fraction is a
#' draw), and in the cached cells the realised mean IBD is below
#' $1 - (1 - s)D$ computed from the cell's own mean `rpg` by
#' `r fmt(min(1 - (1 - MB$s) * (1 - u4$rpg) - u4$ibd), 3)` to
#' `r fmt(max(1 - (1 - MB$s) * (1 - u4$rpg) - u4$ibd), 3)`. The cached
#' column `rpg` (the realised recurrent-parent genome, $1 - D$) of the same cells
#' gives a realised $D$ of `r fmt(min(1 - u4$rpg), 3)` to `r fmt(max(1 - u4$rpg), 3)`,
#' that is `r fmt(100 * min(1 - u4$rpg), 1)`% to `r fmt(100 * max(1 - u4$rpg), 1)`% donor
#' genome (table not shown; IBD is the quantity of @tbl-bc-ibd). `rec_drag` scores
#' background as its tie-break, so these are the means of that index and not those of
#' plants on which no background was scored.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-ibd
#| echo: false
d <- mb_uni[mb_uni$strategy == mabc_opt$main_strategy & mb_uni$s == MB$s &
              mb_uni$gen == MB$n_bc, c("genes", "N", "n_rep", "ibd", "p_ibd", "p_lost")]
miss <- d$p_ibd < MB$P
# replicates that kept the genes and still missed the IBD target, worst cell
bg_miss <- max(1 - d$p_lost[miss] - d$p_ibd[miss])
knitr::kable(
  reshape(d[d$N %in% c(20, 80, 200, 400), c("genes", "N", "ibd")],
          idvar = "genes", timevar = "N", direction = "wide"),
  row.names = FALSE, digits = 3,
  col.names = c("genes", paste("IBD, N =", c(20, 80, 200, 400))),
  caption = sprintf(
    "Mean IBD with the elite at BC%d, over the replicates that kept all targets, under the drag-priority index (%s), s = %.2f, uniform schedule of N plants per generation, %d-%d replicates per cell (mabc_uniform.csv); means only, no dispersion shown. P(IBD >= %.2f) reached %.2f in %d of %d cells of the whole grid (all four gene numbers, all %d sizes); in the cells where it did not, the failure was losing the genes: the proportion of replicates that kept the genes and missed the IBD target is at most %.3f.",
    MB$n_bc, mabc_opt$main_strategy, MB$s, min(d$n_rep), max(d$n_rep),
    MB$ibd_target, MB$P, sum(!miss), nrow(d), length(unique(d$N)), bg_miss))

#' 
#' At $s = `r MB$s`$ that leaves **linkage drag** -- the donor chromosome still
#' attached to each target -- as the criterion still binding at the larger sizes of
#' this scan under `rec_drag`. It is not the only criterion that population size
#' reduces: foreground loss falls with $N$ (the proportions lost at 40 and 60 plants quoted for four genes in this section) and, at $s = 0$, so does the
#' shortfall of the IBD criterion (@tbl-bc-s0-index). Drag is the criterion the rest of
#' the chapter is about, at $s = `r MB$s`$.
#' 
#' **The drag criterion, stated once.** The drag of a plant is `drag_total()`: for
#' each target, the length in cM of the contiguous donor segment that contains it,
#' measured edge to edge on the 5 cM lattice, summed over the targets (the segments
#' of linked targets count once). Every "drag ceiling" of this chapter is the
#' **pooled** criterion: summed drag $\le `r MB$drag_per_gene`\,k$ cM, that is the
#' option `drag_per_gene` multiplied by $k$ (`R/08_mabc.R`), equivalently a mean of at
#' most `r MB$drag_per_gene` cM per gene. It is not a ceiling on each gene: at
#' $k = 4$ a plant passes with one gene carrying up to
#' $`r MB$drag_per_gene`k - `r mabc_opt$spacing_cM`(k - 1) =
#' `r MB$drag_per_gene * 4 - mabc_opt$spacing_cM * 3`$ cM when the other three sit on
#' the one-cell floor of `r mabc_opt$spacing_cM` cM. At $k = 1$ the two readings
#' coincide. The per-gene reading, the maximum over the targets of the drag of that
#' target at most `r MB$drag_per_gene` cM, is computed beside the pooled one in
#' @tbl-bc-pergene.
#' 
#' **The statement depends on $s$.** The donor-specific fraction is $(1-s)D$
#' (@eq-bc-ibd), so at $s = 0$ no donor genome is free. The cached scan ran the
#' drag-priority index only at $s = `r MB$s`$ (`mabc_uniform.csv` has `rec_bg` at
#' three values of $s$ and the other policies at 0.60 only), so it cannot say what
#' happens at $s = 0$. @tbl-bc-s0 re-runs it live, from the package functions, for
#' `rec_drag`, four genes, uniform schedules, the same drag ceiling, IBD target and
#' 5 cM grid, with `make_shared_ibd(s = 0)` (no shared tracts) against $s = `r MB$s`$.
#' The two values of $s$ are independent runs, not paired.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-s0
map4 <- build_map(maize_chr_len, spacing_cM = mabc_opt$spacing_cM)
w4   <- marker_weights(map4)
tg4  <- target_indices(map4, k = 4)
n_s0 <- 500
s0_grid <- expand.grid(s = c(0, MB$s), N = c(60, 200, 400))
s0_one <- function(s, N, i) {
  # one seed per (s, N, replicate): the draw of the mask and of the meioses
  set.seed(1e6 * (s > 0) + 1e4 * (N / 20) + i)
  sh <- make_shared_ibd(map4, s = s, mw = w4, target_idx = tg4)
  tj <- run_bc_program(rep(N, mabc_opt$n_bc), s, mabc_opt$main_strategy, map4,
                       mabc_opt, tg4, w4, shared = sh)$traj
  last <- tj[nrow(tj), ]
  c(kept = !last$fail && nrow(tj) == mabc_opt$n_bc, ibd = last$ibd)
}
s0 <- do.call(rbind, lapply(seq_len(nrow(s0_grid)), function(j) {
  a <- t(vapply(seq_len(n_s0), function(i) s0_one(s0_grid$s[j], s0_grid$N[j], i),
                numeric(2)))
  kept <- a[, "kept"] == 1
  x <- sum(kept & a[, "ibd"] >= MB$ibd_target)
  data.frame(s = s0_grid$s[j], N = s0_grid$N[j], p_lost = mean(!kept),
             ibd_mean = mean(a[kept, "ibd"]), ibd_sd = sd(a[kept, "ibd"]),
             p_ibd = x / n_s0, lo = cp_lo(x, n_s0), hi = cp_hi(x, n_s0))
}))
knitr::kable(s0, row.names = FALSE, digits = 3,
  col.names = c("s", "N (plants/gen)", "P(lost)", "mean IBD (kept)", "s.d. IBD (kept)",
                "P(IBD)", "P(IBD) lo", "P(IBD) hi"),
  caption = sprintf("Recovery of the recurrent parent at BC%d under the drag-priority index (rec_drag), four genes, uniform schedule of N plants per generation, %d replicates per row, each with its own seed (1e6 (s > 0) + 1e4 N/20 + replicate). P(lost): proportion of replicates that lost a target. Mean and s.d. of IBD: over the replicates that kept all targets. P(IBD): proportion of all replicates, a lost one counting as a failure, with IBD >= %.2f; P(IBD) lo, P(IBD) hi: Clopper-Pearson 95%% interval of P(IBD). s = 0: no shared tracts; s = %.2f: the value of the rest of the chapter. Unpaired runs; IBD criterion only (not the joint drag-and-IBD criterion).",
    mabc_opt$n_bc, n_s0, MB$ibd_target, MB$s))

#' 
## -----------------------------------------------------------------------------
#| include: false
s0c <- function(s, N) s0[s0$s == s & s0$N == N, ]
stopifnot(all(s0$p_ibd[s0$s == 0] < MB$P), all(s0$hi[s0$s == 0] < MB$P))

#' 
#' At $s = 0$ the mean IBD among replicates that kept the targets is
#' `r fmt(s0c(0, 200)$ibd_mean, 3)` (s.d. `r fmt(s0c(0, 200)$ibd_sd, 3)`) at 200
#' plants per generation, and P(IBD $\ge `r MB$ibd_target`$) is
#' `r fmt(s0c(0, 200)$p_ibd, 3)` [`r fmt(s0c(0, 200)$lo, 3)`,
#' `r fmt(s0c(0, 200)$hi, 3)`], against `r fmt(s0c(MB$s, 200)$p_ibd, 3)`
#' [`r fmt(s0c(MB$s, 200)$lo, 3)`, `r fmt(s0c(MB$s, 200)$hi, 3)`] at $s = `r MB$s`$
#' in the same code (the cached scan has `r fmt(u4$p_ibd[u4$N == 200], 3)` at that
#' cell). At 400 plants P(IBD) at $s = 0$ is `r fmt(s0c(0, 400)$p_ibd, 3)`
#' [`r fmt(s0c(0, 400)$lo, 3)`, `r fmt(s0c(0, 400)$hi, 3)`]. At all three sizes
#' the upper limit at $s = 0$ is below $`r MB$P`$. The inference is that, under
#' `rec_drag`, the IBD criterion is not certified at $s = 0$ in this range of $N$,
#' and that the three statements of this section -- only linkage drag binds, recovery
#' is not limiting, the IBD criterion was already satisfied -- hold at
#' $s = `r MB$s`$ and not in general. @tbl-bc-s0 is `rec_drag` only; the
#' background-priority index, sizes up to 4000 plants and the joint drag-and-IBD
#' criterion at $s = 0$ are in @tbl-bc-s0-index, after the two indices have been
#' introduced, and they qualify the word "binds" there. Neither table covers any
#' $k$ other than 4, any other drag ceiling, IBD target or marker grid, and each is
#' one seed scheme.
#' 
#' ::: {.callout-warning}
#' ## The reframing
#' 
#' An index that spends its decisive stage on background recovery is spending it on
#' a criterion that, at $s = `r MB$s`$, was already satisfied. @sec-bc-index compares
#' that index with one that spends the stage on linkage drag, at $s = `r MB$s`$; the
#' conclusion about four genes reverses between them. At $s = 0$ the same comparison (@tbl-bc-s0-index)
#' does not favour one index at every $N$.
#' :::
#' 
#' ## Which selection index {#sec-bc-index}
#' 
#' Four policies (@tbl-bc-policies), all applied to foreground-positive plants only:
#' 
#' | Key | Rule |
#' |---|---|
#' | `bg` | minimise background donor content |
#' | `rec12` | recombinant selection in BC1-BC2 only, then background |
#' | `rec_bg` | recombinant selection throughout, **background** decides among survivors |
#' | `rec_drag` | recombinant selection throughout, **linkage drag** decides, background breaks ties |
#' 
#' : The four selection policies, by the key used in `mabc_uniform.csv` and in `run_bc_program(strategy =)`. All are applied to foreground-positive plants only. {#tbl-bc-policies}
#' 
#' `rec_bg` is the natural-looking two-stage rule: truncate to the
#' `r 100 * mabc_opt$rec_keep`% of the foreground-positive plants with the least drag
#' (the option `rec_keep` of `mabc_opt`, here `r mabc_opt$rec_keep`; it is a tuning
#' parameter and none of the cached tables varies it), then pick the cleanest
#' background among the survivors. Stage 2 discards stage 1. The plant with the least
#' drag survives the truncation and then loses to a sibling that happens to carry
#' less donor genome somewhere irrelevant. `rec_drag` is the limit of `rec_bg` as the
#' kept fraction shrinks to one plant, up to ties in drag, and the dependence of
#' `rec_bg` on `rec_keep` is measured in @tbl-bc-pergene.
#' 
#' @fig-bc-index and @tbl-bc-index compare the two on common random numbers:
#' `mabc_index_comparison.csv`, in which the label `script` is `rec_bg` and `drag`
#' is `rec_drag` (the `strategy` column), uniform schedules of $N$ plants in each
#' of the three backcrosses.
#' 
## -----------------------------------------------------------------------------
#| label: fig-bc-index
#| echo: false
#| fig-width: 9
#| fig-height: 4.4
#| fig-cap: !expr cap_idx
#| fig-alt: "Two panels, three genes and four genes: probability of meeting the joint drag-and-IBD criterion against plants per generation, for the background-priority index (red) and the drag-priority index (green), each point with a 95 percent Clopper-Pearson interval bar, and a dotted reference line at 0.95"
op <- par(mfrow = c(1, 2), mar = c(4.3, 4.4, 2.6, 0.8))
cols <- c(script = "#c0392b", drag = "#2e7d32")
for (k in c(3, 4)) {
  d <- mb_idx[mb_idx$k == k, ]
  plot(NA, xlim = range(d$N), ylim = c(0, 1), xlab = "Plants per generation",
       ylab = "P( drag ceiling AND IBD target )",
       main = sprintf("%d genes", k))
  grid(col = "grey92", lty = 1); abline(h = 0.95, lty = 3, col = "grey30", lwd = 2)
  for (ix in names(cols)) {
    dd <- d[d$index == ix, ]
    arrows(dd$N, dd$lo, dd$N, dd$hi, length = 0.03, angle = 90, code = 3,
           col = cols[ix], lwd = 1.6)
    lines(dd$N, dd$p_both, col = cols[ix], lwd = 2.4, type = "b", pch = 19)
  }
  if (k == 3) legend("bottomright", c("background-priority", "drag-priority"),
                     col = cols, lwd = 2.4, pch = 19, bty = "n", cex = 0.85)
}
par(op)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-index
#| echo: false
wi <- reshape(mb_idx[, c("k", "N", "index", "drag", "ibd", "p_ibd", "p_both", "lo")],
             idvar = c("k", "N"), timevar = "index", direction = "wide")
lg <- mb_idx[order(mb_idx$k, mb_idx$N, mb_idx$strategy),
             c("k", "N", "strategy", "drag", "ibd", "p_ibd", "p_both", "lo")]
knitr::kable(lg, row.names = FALSE, digits = 3,
  col.names = c("genes", "N (plants/gen)", "index", "drag (cM)", "IBD", "P(IBD)",
                "P(both)", "P(both) lo"),
  caption = sprintf("Background-priority (rec_bg) against drag-priority (rec_drag) index, one row per index and cell. %d replicates per cell, s = %.2f, same seeds and same shared-IBD backbone for both indices. drag: mean linkage drag at BC%d; IBD: mean IBD with the elite; P(IBD): proportion of replicates with IBD >= %.2f; P(both): proportion meeting drag and IBD criteria; P(both) lo: its Clopper-Pearson 95%% lower bound.",
    unique(mb_idx$n_rep), unique(mb_idx$s), MB$n_bc, MB$ibd_target))

#' 
## -----------------------------------------------------------------------------
#| include: false
dg <- mb_idx[mb_idx$index == "drag", ]
dg4 <- dg[dg$k == 4, ]
N_cert <- min(dg4$N[dg4$lo >= MB$P])
N_prev <- max(dg4$N[dg4$N < N_cert])

#' 
#' Averaged over the `r nrow(wi)` cells, the drag-priority index gives up
#' `r fmt(100 * mean(wi$ibd.script - wi$ibd.drag), 1)` percentage points of IBD and
#' removes `r fmt(mean(wi$drag.script - wi$drag.drag), 1)` cM of drag. Under it the
#' proportion of replicates meeting the IBD target is at least
#' `r fmt(min(dg$p_ibd), 3)`; the lowest value, at four genes and
#' `r dg$N[which.min(dg$p_ibd)]` plants, equals one minus the proportion of
#' replicates that lost a gene (`r fmt(dg$p_lost[which.min(dg$p_ibd)], 3)`), so
#' that shortfall is foreground failure, not background. The IBD cost of the index
#' therefore does not bind at these cells, all at $s = `r MB$s`$.
#' 
#' Four genes are certified under `rec_drag` -- Clopper-Pearson lower bound at or
#' above `r MB$P` -- at `r N_cert` plants per generation, where P(both) is
#' `r fmt(dg4$p_both[dg4$N == N_cert], 3)` with lower bound
#' `r fmt(dg4$lo[dg4$N == N_cert], 3)`. At `r N_prev` plants, the next size tested,
#' the lower bound is `r fmt(dg4$lo[dg4$N == N_prev], 3)` and the cell is not
#' certified; the grid does not locate the smallest certifying $N$ between the two.
#' The uniform scan of @tbl-bc-ibd estimates the same cell at `r N_cert` plants
#' independently, on `r u4$n_rep[u4$N == N_cert]` replicates instead of
#' `r unique(mb_idx$n_rep)`: `r fmt(u4$p_both[u4$N == N_cert], 3)`, interval
#' [`r fmt(u4$p_both_lo[u4$N == N_cert], 3)`, `r fmt(u4$p_both_hi[u4$N == N_cert], 3)`],
#' which overlaps the paired estimate and does not certify on its own lower bound;
#' the paired table is the more precise of the two. Under the background-priority
#' index (`rec_keep` = `r mabc_opt$rec_keep`) the same cell reaches
#' `r fmt(mb_idx$p_both[mb_idx$k == 4 & mb_idx$index == "script" & mb_idx$N == N_cert], 3)`,
#' and its dependence on `rec_keep` is in @tbl-bc-pergene. All of this is the *pooled* drag criterion of @sec-bc-criteria;
#' "four genes certified" does not mean every gene is within 30 cM.
#' 
## -----------------------------------------------------------------------------
#| label: bc-cell-helper
#| include: false
# One paired cell: R replicates, each with its own seed (drawn from `seed`),
# set immediately before the shared-mask draw and again before the meioses, so
# every index sees the same mask and the same meioses (common random numbers;
# the recipe of paired_cell() in inst/scripts/run_mabc.R). The three counts are
# P(IBD), P(IBD and pooled drag <= 30 k cM) and P(IBD and every target's own drag
# <= 30 cM); a replicate that lost a target counts as a failure in all three.
bc_cell <- function(k, N, s, strategy, R, seed, rec_keep = mabc_opt$rec_keep) {
  opt <- mabc_opt; opt$rec_keep <- rec_keep
  tg <- target_indices(map4, k)
  set.seed(seed); rs <- sample.int(.Machine$integer.max, R)
  res <- t(vapply(seq_len(R), function(i) {
    set.seed(rs[i]); sh <- make_shared_ibd(map4, s, w4, opt$ibd_block_cM, tg)
    set.seed(rs[i])
    pr <- run_bc_program(rep(N, opt$n_bc), s, strategy, map4, opt, tg, w4, sh)
    tj <- pr$traj
    if (nrow(tj) < opt$n_bc || tj$fail[opt$n_bc])
      return(c(kept = 0, ibd = NA, pool = NA, maxg = NA))
    c(kept = 1, ibd = tj$ibd[opt$n_bc], pool = tj$drag[opt$n_bc],
      maxg = max(vapply(tg, function(t) drag_total(pr$Hfinal, map4, t), numeric(1))))
  }, numeric(4)))
  ok <- res[, "kept"] == 1 & res[, "ibd"] >= opt$target_ibd
  x <- c(ibd = sum(ok), pool = sum(ok & res[, "pool"] <= opt$drag_per_gene * k),
         maxg = sum(ok & res[, "maxg"] <= opt$drag_per_gene))
  data.frame(k = k, N = N, s = s, strategy = strategy, rec_keep = rec_keep, R = R,
             p_ibd = x[["ibd"]] / R, p_pool = x[["pool"]] / R,
             pool_lo = cp_lo(x[["pool"]], R), pool_hi = cp_hi(x[["pool"]], R),
             p_maxg = x[["maxg"]] / R, maxg_lo = cp_lo(x[["maxg"]], R),
             maxg_hi = cp_hi(x[["maxg"]], R))
}

#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-pergene
n_pg <- 300; seed_pg <- 777000
pg_cells <- rbind(
  data.frame(strategy = "rec_drag", rec_keep = NA_real_, N = c(400, 1000)),
  expand.grid(strategy = "rec_bg", rec_keep = c(0.25, 0.10, 0.05, 0.02), N = c(400, 1000),
              stringsAsFactors = FALSE))
pg <- do.call(rbind, lapply(seq_len(nrow(pg_cells)), function(j) {
  rk <- pg_cells$rec_keep[j]
  bc_cell(4, pg_cells$N[j], MB$s, pg_cells$strategy[j], n_pg, seed_pg + pg_cells$N[j],
          if (is.na(rk)) mabc_opt$rec_keep else rk)
}))
pg$rec_keep[pg$strategy == "rec_drag"] <- NA
# the live pooled cells at 400 plants agree with the cached paired table (intervals overlap)
for (st in c("script", "drag")) {
  cc <- mb_idx[mb_idx$k == 4 & mb_idx$N == 400 & mb_idx$index == st, ]
  lv <- pg[pg$N == 400 & pg$strategy == c(drag = "rec_drag", script = "rec_bg")[[st]] &
             (is.na(pg$rec_keep) | pg$rec_keep == mabc_opt$rec_keep), ]
  stopifnot(cc$lo <= lv$pool_hi, lv$pool_lo <= cc$hi)
}
ci <- function(p, lo, hi) sprintf("%.3f [%.3f, %.3f]", p, lo, hi)
knitr::kable(data.frame(index = pg$strategy, rec_keep = ifelse(is.na(pg$rec_keep), "--", format(pg$rec_keep)),
                        `N (plants/gen)` = pg$N,
                        `P, pooled drag` = ci(pg$p_pool, pg$pool_lo, pg$pool_hi),
                        `P, per-gene drag` = ci(pg$p_maxg, pg$maxg_lo, pg$maxg_hi),
                        check.names = FALSE), row.names = FALSE,
  caption = sprintf("Four genes, s = %.2f, uniform schedule of N plants per generation, %d replicates per row, paired (common random numbers; seed %d + N, the same for every row of an N). Both columns are P(IBD >= %.2f and drag criterion at BC%d), a lost target counting as a failure, with Clopper-Pearson 95%% intervals. P, pooled drag: summed drag <= %d x 4 cM, the criterion of the cached tables. P, per-gene drag: every target's own drag <= %d cM. rec_keep: the fraction of foreground-positive plants kept by the drag truncation of rec_bg; rec_drag does not use it. Live run, not cached.",
    MB$s, n_pg, seed_pg, MB$ibd_target, mabc_opt$n_bc, MB$drag_per_gene, MB$drag_per_gene))

#' 
## -----------------------------------------------------------------------------
#| include: false
pgc <- function(st, N, rk = NA_real_) {
  r <- pg[pg$strategy == st & pg$N == N & (if (is.na(rk)) is.na(pg$rec_keep) else
          pg$rec_keep == rk), ]
  stopifnot(nrow(r) == 1); r
}
pgb <- function(rk, N) fmt(pgc("rec_bg", N, rk)$p_pool, 3)
# statements of the text that rest on this table
stopifnot(all(pg$p_maxg < MB$P),                              # no row reaches P per gene
          pgc("rec_bg", 400, 0.25)$pool_lo < MB$P,           # rec_bg at 0.25 does not certify
          pgc("rec_bg", 1000, 0.25)$pool_lo < MB$P,
          pgc("rec_bg", 1000, 0.25)$p_pool > pgc("rec_bg", 400, 0.25)$p_pool,
          pgc("rec_bg", 400, 0.25)$p_pool < pgc("rec_bg", 400, 0.02)$p_pool)

#' 
#' Result: under the pooled criterion `rec_drag` reaches
#' `r fmt(pgc("rec_drag", 400)$p_pool, 3)` at 400 plants and
#' `r fmt(pgc("rec_drag", 1000)$p_pool, 3)` at 1000; under the per-gene reading it
#' reaches `r fmt(pgc("rec_drag", 400)$p_maxg, 3)` and
#' `r fmt(pgc("rec_drag", 1000)$p_maxg, 3)`, and no row of @tbl-bc-pergene reaches
#' `r MB$P` on that reading (largest `r fmt(max(pg$p_maxg), 3)`). The inference is that
#' "four genes certified at `r N_cert` plants" is a statement about the pooled
#' criterion, true there and not true if the criterion is read as a ceiling on each
#' gene; the chapter's criterion is the pooled one and it is the one the cached tables
#' and the engine implement. This is a 300-replicate, one-seed-scheme run, so it
#' establishes that the two readings differ materially, not the size of the gap to two
#' digits.
#' 
#' Under `rec_bg` the pooled P(both) at 400 plants is `r pgb(0.25, 400)` at
#' `rec_keep` = 0.25, `r pgb(0.10, 400)` at 0.10, `r pgb(0.05, 400)` at 0.05 and
#' `r pgb(0.02, 400)` at 0.02 (`rec_drag`: `r fmt(pgc("rec_drag", 400)$p_pool, 3)`); at
#' 1000 plants `r pgb(0.25, 1000)`, `r pgb(0.10, 1000)`, `r pgb(0.05, 1000)` and
#' `r pgb(0.02, 1000)`. The four values of `rec_keep` were fixed before the run and no
#' other value was run. The inference is that the shortfall of `rec_bg` against
#' `rec_drag` in the cached tables is the shortfall of `rec_bg` at
#' `rec_keep` = `r mabc_opt$rec_keep` specifically: the two-stage rule approaches
#' `rec_drag` as the kept fraction shrinks, so "the index" is a family indexed by
#' `rec_keep`. At $s = `r MB$s`$, in this generating model, the unreachability of the
#' ceiling at four genes was a property of `rec_bg` at `rec_keep` =
#' `r mabc_opt$rec_keep` and not of the cross simulated; the claim does not extend to
#' other two-stage rules, to combined indices or to other $s$. At 400 plants `rec_bg`
#' at `rec_keep` = 0.25 does not certify and at 1000 plants it does not either
#' (`r pgb(0.25, 1000)`, lower bound `r fmt(pgc("rec_bg", 1000, 0.25)$pool_lo, 3)`),
#' but the proportion is still rising at the largest size run, so what these data show
#' is a larger required $N$ for that rule and not a ceiling below `r MB$P`. The
#' cached tables hold no `rec_bg` cell beyond 400 plants.
#' 
#' The proportion of replicates meeting the IBD criterion alone and the drag-and-IBD
#' criterion at $s = 0$, where recovery of the elite is not free, are in
#' @tbl-bc-s0-index:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-s0-index
n_s0i <- 300; seed_s0i <- 555000
s0i <- do.call(rbind, lapply(c("rec_drag", "rec_bg"), function(st)
  do.call(rbind, lapply(c(400, 1000, 2000, 4000), function(N)
    bc_cell(4, N, 0, st, n_s0i, seed_s0i + N)))))
knitr::kable(data.frame(index = s0i$strategy, `N (plants/gen)` = s0i$N, `P(IBD)` = s0i$p_ibd,
                        `P(both)` = ci(s0i$p_pool, s0i$pool_lo, s0i$pool_hi),
                        check.names = FALSE), row.names = FALSE, digits = 3,
  caption = sprintf("Four genes, s = 0 (no shared tracts), uniform schedule of N plants per generation, %d replicates per row, paired between the two indices (common random numbers, seed %d + N), rec_bg at rec_keep = %.2f. P(IBD): proportion with IBD >= %.2f at BC%d, a lost target counting as a failure. P(both): IBD >= %.2f and pooled drag <= %d x %d cM, with a Clopper-Pearson 95%% interval. Live run, not cached; one seed scheme.",
    n_s0i, seed_s0i, mabc_opt$rec_keep, MB$ibd_target, mabc_opt$n_bc, MB$ibd_target,
    MB$drag_per_gene, 4L))
s0g <- function(st, N) s0i[s0i$strategy == st & s0i$N == N, ]
# statements of the text that rest on this table, asserted as inequalities for the
# seed scheme above; their stability across other seed schemes is not asserted here.
# rec_drag and rec_bg at 1000 plants are within Clopper-Pearson noise of each other,
# so "close" is asserted as overlapping intervals and not as a difference below a
# fixed margin
stopifnot(all(s0i$p_ibd[s0i$strategy == "rec_bg"] == min(s0i$p_ibd[s0i$strategy == "rec_bg"])),
          s0g("rec_drag", 4000)$p_ibd > s0g("rec_drag", 400)$p_ibd,
          s0g("rec_drag", 400)$p_pool > s0g("rec_bg", 400)$p_pool,
          s0g("rec_drag", 1000)$pool_lo <= s0g("rec_bg", 1000)$pool_hi,
          s0g("rec_bg", 1000)$pool_lo <= s0g("rec_drag", 1000)$pool_hi,
          s0g("rec_bg", 4000)$p_pool > s0g("rec_drag", 4000)$p_pool,
          s0g("rec_drag", 4000)$pool_lo < MB$P)
# IBD criterion alone, rec_drag: Clopper-Pearson interval from the count
ibd_ci <- function(st, N) {
  x <- round(s0g(st, N)$p_ibd * n_s0i)
  c(lo = cp_lo(x, n_s0i), hi = cp_hi(x, n_s0i))
}
# the same cell (rec_drag, 400 plants, s = 0) is also in tbl-bc-s0 (unpaired, other seeds)
stopifnot(ibd_ci("rec_drag", 400)[["lo"]] <= s0c(0, 400)$hi,
          s0c(0, 400)$lo <= ibd_ci("rec_drag", 400)[["hi"]])

#' 
#' At $s = 0$ the IBD criterion alone under `rec_drag` is
#' `r fmt(s0g("rec_drag", 400)$p_ibd, 3)` at 400 plants and
#' `r fmt(s0g("rec_drag", 4000)$p_ibd, 3)` at 4000, rising slowly; under `rec_bg`, which
#' spends its second stage on background, it is
#' `r fmt(min(s0i$p_ibd[s0i$strategy == "rec_bg"]), 3)` at every size. For the joint
#' criterion `rec_drag` leads at 400 plants (`r fmt(s0g("rec_drag", 400)$p_pool, 3)`
#' against `r fmt(s0g("rec_bg", 400)$p_pool, 3)`), the two are close at 1000
#' (`r fmt(s0g("rec_drag", 1000)$p_pool, 3)` against
#' `r fmt(s0g("rec_bg", 1000)$p_pool, 3)`), and `rec_bg` leads at 4000
#' (`r fmt(s0g("rec_bg", 4000)$p_pool, 3)` against
#' `r fmt(s0g("rec_drag", 4000)$p_pool, 3)`). The cell of `rec_drag` at 400 plants and
#' $s = 0$ is also in @tbl-bc-s0, an unpaired run of `r n_s0` replicates with other
#' seeds, which gives `r fmt(s0c(0, 400)$p_ibd, 3)`
#' [`r fmt(s0c(0, 400)$lo, 3)`, `r fmt(s0c(0, 400)$hi, 3)`] against
#' `r fmt(s0g("rec_drag", 400)$p_ibd, 3)`
#' [`r fmt(ibd_ci("rec_drag", 400)[["lo"]], 3)`, `r fmt(ibd_ci("rec_drag", 400)[["hi"]], 3)`]
#' here: two estimates of one quantity whose intervals overlap, so their difference is
#' read as Monte Carlo error and the comparison between indices is made only within the
#' paired table. The inference is that at $s = 0$ neither
#' criterion binds independently of the index: the IBD criterion is the one `rec_drag`
#' fails slowly and `rec_bg` does not fail, the drag criterion is the one `rec_bg`
#' fails at small $N$, and the drag segments are part of the donor dosage, so the two
#' criteria are not separable. The rise of `rec_drag` over 400 to 4000 plants is slow, and
#' its two largest sizes differ by
#' `r fmt(abs(s0g("rec_drag", 4000)$p_ibd - s0g("rec_drag", 2000)$p_ibd), 3)`
#' (P(IBD) `r fmt(s0g("rec_drag", 2000)$p_ibd, 3)` at 2000 and
#' `r fmt(s0g("rec_drag", 4000)$p_ibd, 3)` at 4000), less than the binomial standard error
#' of either (`r fmt(sqrt(s0g("rec_drag", 4000)$p_ibd * (1 - s0g("rec_drag", 4000)$p_ibd) / n_s0i), 3)`
#' at 4000), so these rows distinguish neither a plateau nor a continued rise. At 4000
#' plants the 95% interval of P(IBD) alone is
#' [`r fmt(ibd_ci("rec_drag", 4000)[["lo"]], 3)`, `r fmt(ibd_ci("rec_drag", 4000)[["hi"]], 3)`],
#' which contains `r MB$P`: the IBD criterion alone is not certified at `r MB$P` there,
#' and it is not shown to be below it either; its point estimate is
#' `r fmt(MB$P - s0g("rec_drag", 4000)$p_ibd, 3)` below `r MB$P` for this seed scheme
#' and another could fall on either side. The lower bound of the joint criterion at 4000
#' plants (`r fmt(s0g("rec_drag", 4000)$pool_lo, 3)`) is below `r MB$P`: it does not
#' certify at the largest size run. The rows are one seed
#' scheme and 300 replicates, and the ordering of the two indices at $s = 0$ is not
#' established for $N$ between the sizes run.
#' 
#' ## How long to keep selecting recombinants
#' 
#' @fig-bc-policies shows the four policies of @tbl-bc-policies over the uniform scan.
#' Its right panel is the drag ceiling alone, not the joint drag-and-IBD criterion of
#' @fig-bc-index and @tbl-bc-ibd, so its proportions are not comparable with
#' those.
#' 
## -----------------------------------------------------------------------------
#| label: fig-bc-policies
#| echo: false
#| fig-cap: !expr cap_pol
#| fig-alt: "Two panels against plants per generation: mean linkage drag at BC3 falls with population size under all four policies and is lowest, or tied at the one-cell floor, under rec_drag from 40 plants per generation on; the proportion of replicates within the pooled drag ceiling rises with population size and is highest, or tied, under rec_drag from 40 plants on; at 20 plants per generation with three genes rec_bg and rec_drag are not distinguished. Each panel shows one gene (solid lines) and three genes (dashed lines) for the four policies bg, rec12, rec_bg and rec_drag"
knitr::include_graphics(book_fig("mabc_policies.png"))

#' 
## -----------------------------------------------------------------------------
#| include: false
pol <- mb_uni[mb_uni$s == MB$s & mb_uni$gen == MB$n_bc & mb_uni$genes == 3 &
                mb_uni$N == 200, ]
pd <- setNames(pol$drag, pol$strategy)
stopifnot(pd[["rec_bg"]] - pd[["rec_drag"]] > pd[["rec12"]] - pd[["rec_bg"]])
# the alt text of fig-bc-policies: from 40 plants on rec_drag has the lowest mean
# drag and the highest proportion within the ceiling (ties allowed), for 1 and 3 genes
pa <- mb_uni[mb_uni$s == MB$s & mb_uni$gen == MB$n_bc & mb_uni$genes %in% c(1, 3) &
               mb_uni$N >= 40, ]
for (cl in split(pa, list(pa$genes, pa$N)))
  stopifnot(cl$drag[cl$strategy == "rec_drag"] <= min(cl$drag) + 1e-9,
            cl$p_drag[cl$strategy == "rec_drag"] >= max(cl$p_drag) - 1e-9)

#' 
#' `rec12` stops recombinant selection after BC2 and spends the BC3 choice on
#' background, which by BC3 needs no clean-up at $s = `r MB$s`$ (@tbl-bc-ibd). In the uniform scan,
#' three genes, `r unique(pol$N)` plants per generation, $s = `r MB$s`$
#' (`r unique(pol$n_rep)` replicates), mean drag at BC`r MB$n_bc` is
#' `r fmt(pd[["rec12"]], 1)` cM under `rec12`, `r fmt(pd[["rec_bg"]], 1)` cM when
#' recombinant selection continues into BC3 (`rec_bg`), and
#' `r fmt(pd[["rec_drag"]], 1)` cM when drag also decides among the survivors
#' (`rec_drag`). In that cell the point estimate of the second step
#' (`rec_bg` to `rec_drag`) is larger than that of the first (`rec12` to `rec_bg`).
#' These are three unpaired estimates, one per policy, from a scan seeded once
#' for the whole grid, and `mabc_uniform.csv` records no standard deviation of
#' drag, so no dispersion can be attached to either step; whether the first step
#' differs from zero is not resolved by these data. Neither change needs more
#' plants, but both need a drag estimate for each foreground-positive plant: in the
#' simulator `rec_drag` and the truncation of `rec_bg` read `drag_total()` from the
#' whole target-chromosome haplotype, without genotyping error, whereas in practice
#' the extent of a donor segment is bracketed by the markers that flank it, at a
#' density and an error rate that are not modelled (@sec-bc-assumptions).
#' 
#' ## Allocating a fixed budget across BC1, BC2 and BC3
#' 
#' Given a total number of plants to grow, how should they be split between the
#' three backcrosses? @fig-bc-alloc is the coarse scan of `mabc_allocation.csv`. It
#' was run under the background-priority index `rec_bg`, before the index
#' correction of @sec-bc-index (the driver passes `"rec_bg"` to this experiment); its
#' equal-size schedules are closer in mean drag to the `rec_bg` cells of the
#' uniform scan than to the `rec_drag` ones (asserted in the figure's chunk). It is shown as a description of how the success probability
#' varies with the schedule under that index; the comparison of schedules under the
#' drag-priority index is the paired re-run of @tbl-bc-recheck.
#' 
## -----------------------------------------------------------------------------
#| label: fig-bc-alloc
#| echo: false
#| fig-width: 9
#| fig-height: 4.4
#| fig-cap: !expr cap_alloc
#| fig-alt: "Two panels, one gene and three genes: probability of meeting the joint IBD-and-drag criterion against the share of a fixed budget spent on BC1 and BC2, under the background-priority index; faint points are individual schedules and four lines are means within total-plant bins (below 150, 150 to 300, 300 to 500, above 500), with a dotted reference line at 0.95"
# every proportion is a multiple of 1/n_rep
stopifnot(all(abs(MB_alloc$n_rep * mb_alloc$p_both -
                  round(MB_alloc$n_rep * mb_alloc$p_both)) < 1e-9))
# equal-size schedules sit nearer the rec_bg than the rec_drag uniform cells
eq <- mb_alloc[mb_alloc$bc1 == mb_alloc$bc2 & mb_alloc$bc2 == mb_alloc$bc3 &
                 mb_alloc$bc1 %in% mb_uni$N, ]
gap <- function(st) sum(abs(eq$drag - vapply(seq_len(nrow(eq)), function(i)
  mb_uni$drag[mb_uni$strategy == st & mb_uni$s == MB_alloc$s &
                mb_uni$gen == MB$n_bc & mb_uni$genes == eq$genes[i] &
                mb_uni$N == eq$bc1[i]], numeric(1))))
stopifnot(gap("rec_bg") < gap("rec_drag"))
op <- par(mfrow = c(1, 2), mar = c(4.3, 4.4, 2.6, 0.8))
brk <- c(0, 150, 300, 500, Inf); lab <- c("< 150", "150-300", "300-500", "> 500")
cols <- c("#c0392b", "#e67e22", "#27ae60", "#1f5f8b")
for (k in sort(unique(mb_alloc$genes))) {
  d <- mb_alloc[mb_alloc$genes == k, ]
  d$frac <- (d$bc1 + d$bc2) / d$total
  d$bin <- cut(d$total, brk, labels = lab)
  plot(NA, xlim = c(0.3, 1), ylim = c(0, 1),
       xlab = "Share of budget spent on BC1 + BC2",
       ylab = "P( IBD target AND drag ceiling )", main = sprintf("%d gene(s)", k))
  grid(col = "grey92", lty = 1); abline(h = 0.95, lty = 3, col = "grey30", lwd = 2)
  for (i in seq_along(lab)) {
    dd <- d[d$bin == lab[i], ]
    if (!nrow(dd)) next
    points(dd$frac, dd$p_both, col = adjustcolor(cols[i], 0.35), pch = 16, cex = 0.8)
    ag <- aggregate(p_both ~ round(frac, 1), dd, mean)
    lines(ag[[1]], ag[[2]], col = cols[i], lwd = 2.4, type = "b", pch = 19)
  }
  if (k == 1) legend("bottomleft", paste("total", lab), col = cols, lwd = 2,
                     lty = 1, bty = "n", cex = 0.8)
}
par(op)

#' 
#' @tbl-bc-recheck re-runs five schedules at a fixed budget of
#' `r unique(mb_re$total)` plants, `r unique(mb_re$k)` genes, under both indices on
#' common random numbers (`mabc_allocation_recheck.csv`). The two indices are
#' paired within a schedule; the schedules are not paired with each other, so a
#' comparison between schedules is between independent binomial proportions.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-recheck
#| echo: false
#| tbl-cap: !expr cap_recheck
mr <- mb_re[order(mb_re$index != "script", match(mb_re$sched, unique(mb_re$sched))),
            c("index", "sched", "drag", "p_lost", "p_both", "lo", "hi")]
mr$index <- ifelse(mr$index == "script", "rec_bg", "rec_drag")
knitr::kable(mr, row.names = FALSE, digits = 3,
  col.names = c("index", "BC1/BC2/BC3 (plants)", "drag (cM)", "P(lost)", "P(both)", "P(both) lo", "P(both) hi"))

#' 
## -----------------------------------------------------------------------------
#| include: false
rd <- mb_re[mb_re$index == "drag", ]
rd <- rd[order(-rd$p_both), ]
q3 <- 0.5^unique(mb_re$k)               # foreground probability per plant
small <- rd[pmin(rd$bc1, rd$bc2, rd$bc3) == 20, ]
# unpaired z between two schedules; separated means |z| >= 2
n_re <- unique(mb_re$n_rep)
zf <- function(p1, p2) (p1 - p2) / sqrt((p1 * (1 - p1) + p2 * (1 - p2)) / n_re)
z_top <- zf(rd$p_both[1], rd$p_both[2])
# per index, ascending P(both): the two 20-plant schedules are the two lowest
# point estimates; z of the third lowest against the second lowest
asc <- lapply(split(mb_re, mb_re$index), function(r) r[order(r$p_both), ])
for (r in asc) stopifnot(setequal(r$sched[1:2], small$sched))
z_low <- vapply(asc, function(r) zf(r$p_both[3], r$p_both[2]), numeric(1))
stopifnot(abs(z_top) < 2, z_low[["drag"]] >= 2, z_low[["script"]] < 2)
# P(both | targets kept); a replicate that lost a target fails the criterion
rd$p_kept <- rd$p_both / (1 - rd$p_lost)
ck <- setNames(rd$p_kept, rd$sched)
best <- rd$p_both[1]
pb <- setNames(rd$p_both, rd$sched); pl <- setNames(rd$p_lost, rd$sched)
# back-loaded: gene loss is most of the deficit; front-loaded: it is not
stopifnot(pl[["20/150/190"]] > (best - pb[["20/150/190"]]) / 2,
          best - ck[["300/40/20"]] > (best - pb[["300/40/20"]]) / 2)

#' 
#' Two schedules are called separated here when $|z| \ge 2$, with
#' $z = (\hat p_1 - \hat p_2) / \sqrt{[\hat p_1(1 - \hat p_1) + \hat p_2(1 - \hat p_2)]/n_{rep}}$,
#' where $\hat p_1, \hat p_2 \in [0, 1]$ are the two P(both) estimates and
#' $n_{rep} = `r n_re`$ the replicates per schedule (independent binomial proportions,
#' normal approximation). Three $z$ values are computed, for pairs chosen after
#' the order of the point estimates was seen (the top two schedules under `rec_drag`,
#' and the third against the second lowest under each index); no multiplicity
#' correction is applied and $|z| \ge 2$ is a descriptive threshold, not a test at a
#' stated level. Under the drag-priority index the balanced schedule
#' `r rd$sched[1]` has the highest point estimate, `r fmt(rd$p_both[1], 3)`
#' [`r fmt(rd$lo[1], 3)`, `r fmt(rd$hi[1], 3)`], against
#' `r rd$sched[2]`, `r fmt(rd$p_both[2], 3)`
#' [`r fmt(rd$lo[2], 3)`, `r fmt(rd$hi[2], 3)`], $z = `r fmt(z_top, 2)`$: the two
#' are not separated. The schedules with a 20-plant generation,
#' `r paste(small$sched, collapse = " and ")`, have the two lowest point estimates
#' under both indices. Under the drag-priority index the higher of the two,
#' `r asc[["drag"]]$sched[2]`, is separated from the next schedule,
#' `r asc[["drag"]]$sched[3]` ($z = `r fmt(z_low[["drag"]], 2)`$); under the
#' background-priority index the higher of the two, `r asc[["script"]]$sched[2]`
#' (`r fmt(asc[["script"]]$p_both[2], 3)`), is not separated from
#' `r asc[["script"]]$sched[3]` (`r fmt(asc[["script"]]$p_both[3], 3)`,
#' $z = `r fmt(z_low[["script"]], 2)`$), so under that index the ranking rests on
#' point estimates only. In the two 20-plant schedules a target was lost in `r fmt(small$p_lost[1], 3)` and
#' `r fmt(small$p_lost[2], 3)` of replicates, against
#' $(1 - (1/2)^{`r unique(mb_re$k)`})^{20} = `r fmt((1 - q3)^20, 3)`$ for one
#' generation of 20 plants with no other cause of loss; the schedules whose
#' smallest generation has 40 plants lose a target in at most
#' `r fmt(max(rd$p_lost[pmin(rd$bc1, rd$bc2, rd$bc3) == 40]), 3)` of replicates
#' ($(1 - (1/2)^{`r unique(mb_re$k)`})^{40} = `r fmt((1 - q3)^40, 3)`$).
#' 
#' Conditioning on the targets being kept (a replicate that lost one counts as a
#' failure, so $P(\text{both} \mid \text{kept}) = P(\text{both}) / (1 - P(\text{lost}))$),
#' the drag-priority success rate is `r fmt(ck[[rd$sched[1]]], 3)` for
#' `r rd$sched[1]`, `r fmt(ck[["20/150/190"]], 3)` for 20/150/190 and
#' `r fmt(ck[["300/40/20"]], 3)` for 300/40/20.
#' 
#' The pattern is consistent with the two extreme schedules failing for different
#' reasons, and no experiment here isolates either mechanism. The back-loaded
#' 20/150/190 loses most of its deficit to foreground failure in its 20-plant BC1;
#' the front-loaded 300/40/20 also loses targets, but most of its deficit remains
#' after conditioning on keeping them, which is what having only 20 BC3 plants
#' among which to select on drag at the last meiosis would produce. Neither pattern
#' requires a difference in how efficiently a BC1 or a BC3 plant
#' reduces drag. The comparison is limited to five schedules at one budget, one gene
#' number and one value of $s$, and it does not order the three schedules without
#' a 20-plant generation beyond the intervals shown. For
#' context only: @hospital2001 concludes analytically that it is generally more
#' profitable to allow three or more backcross generations than to favour
#' recombination in early generations. That result concerns the number of
#' generations for one introgressed gene (with flanking markers), not the allocation
#' of a fixed number of plants among three generations for $k$ genes, so it is a
#' different problem and the comparison is not a test of either.
#' 
#' ## Fixing the stack: selfing against doubled haploids {#sec-bc-fixation}
#' 
#' Backcrossing only ever asks for a heterozygote. Fixation asks for a homozygote
#' at all $k$ targets, and that is where the plant numbers move: the BC3F2 plants
#' needed for `r MB$n_keep` homozygotes are
#' `r fmt((mb_sz$n_F2_3plants / mb_sz$n_BC_1plant)[mb_sz$genes == 1], 1)` times the backcross
#' plants needed for one foreground-positive plant at one gene and
#' `r fmt((mb_sz$n_F2_3plants / mb_sz$n_BC_1plant)[mb_sz$genes == 4], 1)` times at four
#' (@fig-bc-sizing). Selfing a BC3F1 heterozygous at $k$ unlinked targets gives the
#' recessive homozygote at each with probability 1/4, so $q = (1/4)^k$; a doubled
#' haploid (DH) derived from a BC3F1 gamete is homozygous everywhere, and the gamete
#' carries the donor allele at each target with probability 1/2, so $q = (1/2)^k$.
#' 
#' And the requirement is not one plant but `r MB$n_keep`, which is a *cumulative
#' binomial* $P(\text{Bin}(n, q) \ge `r MB$n_keep`) \ge `r MB$P`$, not
#' $1 - (1-q)^n$ (@tbl-bc-fixation; @fig-bc-f2 sets the binomial against simulation).
#' @eq-sizing-n95 of @sec-sizing is the same derivation for a different event (at
#' least one F4 line homozygous at $k$ loci, $q = ((1-H)/2)^k$ with the heterozygosity
#' $H$ of the F2 to F4 scheme); here $n_{keep} = `r MB$n_keep`$ homozygotes are
#' required, from a BC3F1, with $q = (1/4)^k$ or $(1/2)^k$. Both assume independent
#' segregation of the targets and **no segregation distortion**. @sec-sizing found,
#' for one distorter configuration, with loci drawn at random on distinct
#' chromosomes and the result a mean over locus sets, that its neutral closed form (@eq-sizing-n95)
#' understated what the simulated cross needed at $k = 5$; the
#' simulation checked here (`mabc_bcnf2.csv`) is distortion-free, so it cannot show
#' whether the same holds for the BC3F2 binomial. The number of homozygotes kept,
#' $n_{keep} = `r MB$n_keep`$, is a design input of the driver and not a derived
#' quantity; at four genes under selfing the plants needed are
#' `r paste(vapply(c(1, 3, 5), function(n) n_for_count(0.25^4, n, MB$P), numeric(1)), collapse = ", ")`
#' for $n_{keep} = 1, 3, 5$ (@tbl-bc-fixation has $n_{keep} = `r MB$n_keep`$):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-fixation
#| echo: false
#| tbl-cap: !expr cap_fix
knitr::kable(mb_sz[, c("genes", "q_F2", "n_F2_3plants", "q_DH", "n_DH_3lines")],
  row.names = FALSE, digits = c(0, 5, 0, 4, 0),
  col.names = c("genes", "q (selfing)", "BC3F2 plants", "q (DH)", "DH lines"))

#' 
## -----------------------------------------------------------------------------
#| label: fig-bc-sizing
#| echo: false
#| fig-cap: !expr cap_siz
#| fig-alt: !expr alt_siz
knitr::include_graphics(book_fig("mabc_sizing.png"))

#' 
## -----------------------------------------------------------------------------
#| label: fig-bc-f2
#| echo: false
#| fig-width: 8
#| fig-height: 4.6
#| fig-cap: !expr cap_f2
#| fig-alt: "Probability of obtaining at least three BC3F2 plants homozygous at all targets against the number genotyped on a log axis: simulated points follow the dashed binomial curves for one to four genes, each curve shifted right by roughly a factor of four per extra gene"
op <- par(mar = c(4.4, 4.6, 1.2, 0.8))
kcol <- c("#1f5f8b", "#27ae60", "#e67e22", "#c0392b")
plot(NA, xlim = range(mb_f2$n_f2), ylim = c(0, 1), log = "x",
     xlab = "Genotyped BC3F2 plants",
     ylab = sprintf("P( >= %d homozygotes at all targets )", MB$n_keep))
grid(col = "grey92", lty = 1); abline(h = MB$P, lty = 3, col = "grey30", lwd = 2)
nn <- unique(round(exp(seq(log(3), log(max(mb_f2$n_f2)), length.out = 400))))
for (k in sort(unique(mb_f2$genes))) {
  lines(nn, 1 - pbinom(MB$n_keep - 1, nn, 0.25^k), col = kcol[k], lty = 2, lwd = 1.6)
  d <- mb_f2[mb_f2$genes == k, ]
  points(d$n_f2, d$p_ok, col = kcol[k], pch = 19)
}
legend("bottomright", sprintf("%d gene(s): n = %d", mb_sz$genes, mb_sz$n_F2_3plants),
       col = kcol[mb_sz$genes], lwd = 2, pch = 19, bty = "n", cex = 0.85)
par(op)

#' 
#' At four genes that is
#' `r mb_sz$n_F2_3plants[4]` BC3F2 plants against `r mb_sz$n_DH_3lines[4]` DH lines,
#' a factor of
#' `r fmt(mb_sz$n_F2_3plants[4] / mb_sz$n_DH_3lines[4], 1)`. Where DH production
#' is available, the BC3F2 number is not the bottleneck, if the DH step itself
#' delivers a line per gamete: plants and DH lines are not like units, the induction
#' and doubling efficiency of a DH line is not modelled, and no cost per plant is
#' attached to either. These counts size the target genotype only. The criteria of
#' @sec-bc-criteria (drag, IBD) are evaluated at BC3, not on the fixed line, and
#' the drag and IBD of the product of the fixation step are not measured here; nor is
#' a total budget over BC1 to the fixed line stated.
#' 
#' **Without DH there is a staggered alternative.** Do not ask one generation to
#' fix everything. Select BC3F2 plants homozygous at a pre-specified pair of the
#' four targets and heterozygous at the other two, $q = (1/4)^2 (1/2)^2 = 1/64$:
#' `r n_for_count(1/64, MB$n_keep, MB$P)` plants for `r MB$n_keep` such plants at
#' $P = `r MB$P`$. Then self them and close out the remaining two at BC3F3,
#' $q = (1/4)^2$: `r n_for_count(1/16, MB$n_keep, MB$P)` plants. Both stages are sized at $P = `r MB$P`$, so the two-stage chain succeeds with
#' probability about $`r MB$P`^2 = `r fmt(MB$P^2, 3)`$, not `r MB$P`; sizing each at
#' $\sqrt{`r MB$P`}$ gives `r n_for_count(1/64, MB$n_keep, sqrt(MB$P))` and
#' `r n_for_count(1/16, MB$n_keep, sqrt(MB$P))` plants, `r n_for_count(1/64, MB$n_keep, sqrt(MB$P)) + n_for_count(1/16, MB$n_keep, sqrt(MB$P))` in total against
#' `r mb_sz$n_F2_3plants[4]` for one stage, at the cost of one generation. The scheme
#' is analytic only (a cumulative binomial under independent targets); it was not
#' simulated.
#' 
#' ## Running the simulation {#sec-bc-running}
#' 
#' The engine and the decision layer are in `R/08_mabc.R`; the experiment driver
#' is `inst/scripts/run_mabc.R`. The provenance of each cached table is stated at
#' the end of this section.
#' 
#' **One programme, interactively.** Build a map, place the targets, draw the
#' donor-elite sharing, and run the three backcrosses (@tbl-bc-traj):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-traj
#| tbl-cap: "One programme (three genes, s = 0.60, 120 plants per generation, rec_drag, seeds 5 and 6): the plant carried to the next generation, one row per backcross generation. gen: generation; ibd: its IBD with the elite; dose: its donor dosage; drag: its linkage drag in cM; n_fg: foreground-positive plants in the generation; ibd_pop_mean: mean IBD over those foreground-positive plants; fail: whether no foreground-positive plant was found. One replicate: illustrative, no dispersion."
map <- build_map(maize_chr_len, spacing_cM = 5)
w   <- marker_weights(map)
tg  <- target_indices(map, k = 3)              # the first three of maize_targets
set.seed(5)                                    # the donor-elite sharing draw
sh  <- make_shared_ibd(map, s = 0.60, mw = w, target_idx = tg)
set.seed(6)                                    # the three backcross meioses

pr <- run_bc_program(n_sched = c(120, 120, 120), s = 0.60,
                     strategy = "rec_drag", map = map, opt = mabc_opt,
                     tg = tg, w = w, shared = sh)
knitr::kable(pr$traj, row.names = FALSE, digits = 3,
             col.names = c("gen", "ibd", "dose", "drag (cM)", "n_fg", "ibd_pop_mean", "fail"))

#' 
## -----------------------------------------------------------------------------
# The two identities of IBD_E on the same mask, over 200 unselected BC1 plants:
# the sum is exact per plant; the proportionality holds in expectation only.
# Tolerances are checked at this seed only; the relative error varies with
# the seed of both H1 and the mask.
set.seed(8)
H1 <- backcross(matrix(1, map$m, 1), 200, map)
stopifnot(
  isTRUE(all.equal(ibd_elite(H1, w, sh) + donor_specific(H1, w, sh), rep(1, 200))),
  isTRUE(all.equal(mean(donor_specific(H1, w, sh)),
                   (1 - 0.60) * mean(donor_dosage(H1, w)), tolerance = 0.06)),
  isTRUE(all.equal(mean(donor_dosage(H1, w)), expected_donor(1), tolerance = 0.06)))

#' 
#' `n_sched` is the schedule, one entry per backcross, so `c(300, 40, 20)` and
#' `c(120, 120, 120)` are two of the allocations compared in @tbl-bc-recheck. Passing the same
#' `shared` mask to two calls is what makes a comparison between selection indices
#' paired rather than confounded with the donor-elite pair.
#' 
#' **Comparing indices on common random numbers.** Reset the seed before each
#' strategy so the two programmes see the same meioses (@tbl-bc-dragcmp):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-dragcmp
#| tbl-cap: "Linkage drag in cM at BC3 of the programme of @tbl-bc-traj (same map, targets and donor-elite sharing, three genes, s = 0.60, 120 plants per generation), with the meioses redrawn from seed 7 for each index, so the rec_drag value need not equal the BC3 drag of @tbl-bc-traj (seeds 5 and 6). One replicate: illustrative, no dispersion."
drag_of <- function(strategy) {
  set.seed(7)
  run_bc_program(c(120, 120, 120), 0.60, strategy, map, mabc_opt, tg, w,
                 shared = sh)$traj$drag[mabc_opt$n_bc]
}
knitr::kable(data.frame(index = c("rec_bg", "rec_drag"),
                        `drag (cM)` = c(drag_of("rec_bg"), drag_of("rec_drag")),
                        check.names = FALSE),
             row.names = FALSE, digits = 1)

#' 
#' A single replicate is noise; the cells of @tbl-bc-ibd are
#' `r min(mb_uni$n_rep)`-`r max(mb_uni$n_rep)` of these (uniform scan, by $N$) and those of
#' @tbl-bc-index and @tbl-bc-recheck `r unique(mb_idx$n_rep)` (the two paired tables), which is the driver's job.
#' 
#' **The analytical sizing needs no simulation at all.** It is a cumulative
#' binomial, so it is exact and instant (@tbl-bc-sizing-live):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-sizing-live
#| tbl-cap: "Output of sizing_table(k_max = 4, flank_cM = 5, P = 0.95, n_keep = 3), identical to the cached mabc_analytical_sizing.csv (asserted in the chunk). q_foreground, n_BC_1plant: per-plant probability and plants per backcross generation for one foreground-positive plant, as in @tbl-bc-foreground; n_BC_1rec: the same, the plant also being recombinant in the flanking interval; q_F2, n_F2_1plant, n_F2_3plants: selfing, for one and for three homozygotes at all k targets; q_DH, n_DH_3lines: doubled haploids, three lines, as in @tbl-bc-fixation. Exact, no simulation."
st <- sizing_table(k_max = 4, flank_cM = 5, P = 0.95, n_keep = 3)
stopifnot(isTRUE(all.equal(st, mb_sz)))   # the cached table, reproduced exactly
knitr::kable(st, row.names = FALSE, digits = 5)

#' 
#' **The full scans, from the shell.** The driver's full run covers the uniform
#' scan -- `rec_bg` at $s$ = `r paste(sort(unique(mb_uni$s[mb_uni$strategy == "rec_bg"])), collapse = ", ")`
#' and the other three policies at $s = `r MB$s`$, by
#' `r length(unique(mb_uni$genes))` gene numbers by `r length(unique(mb_uni$N))`
#' population sizes, `r min(mb_uni$n_rep)`-`r max(mb_uni$n_rep)` replicates per cell
#' depending on $N$ -- plus the allocation grid and the BCnF2 stage, and writes the
#' CSVs, the figures and a self-contained HTML report. Two further targets write
#' the paired index tables:
#' 
#' ```sh
#' Rscript inst/scripts/run_mabc.R --test              # the driver's self-checks
#' Rscript inst/scripts/run_mabc.R --quick --out=DIR   # reduced grid
#' Rscript inst/scripts/run_mabc.R --out=report/mabc   # the full run
#' Rscript inst/scripts/run_mabc.R --out=book/data \
#'   --only=index_comparison,allocation_recheck        # the two paired tables
#' ```
#' 
#' Provenance of the six cached tables, all written by this driver or its direct
#' predecessor:
#' 
#' - `mabc_index_comparison.csv` and `mabc_allocation_recheck.csv` are written
#'   directly into `book/data` by the `--only=index_comparison,allocation_recheck`
#'   run of the current driver, `r unique(mb_idx$n_rep)` replicates per cell, with
#'   a seed per cell recorded in the `seed` column, so each cell can be re-run in
#'   isolation.
#' - `mabc_analytical_sizing.csv` is the full run's `analytical_sizing.csv`; it has
#'   no random component, and the chunk of @tbl-bc-sizing-live reproduces it exactly.
#' - `mabc_uniform.csv`, `mabc_allocation.csv` and `mabc_bcnf2.csv` (and the two
#'   figures `mabc_policies.png` and `mabc_sizing.png`) are the full run's
#'   `results_uniform.csv`, `results_allocation.csv`, `results_bcnf2.csv` and
#'   figures, copied into `book/data` and `book/figs`, but the cached copies were
#'   produced by the predecessor of the current driver and have not been rewritten
#'   by it. The current driver writes files of the same shape; a bit-for-bit match
#'   is not expected because the full run sets its seed once before the whole scan,
#'   so no single cell can be regenerated in isolation, and no full re-run has been
#'   diffed against them. Replicates: `r min(mb_uni$n_rep)`-`r max(mb_uni$n_rep)`
#'   per cell in the uniform scan, `r MB_alloc$n_rep` per schedule in the
#'   allocation scan, and `r MB_f2$n_rep` per point in the BC3F2 scan
#'   (`r MB_f2$n_rep_large` above `r MB_f2$n_large` plants), the defaults of
#'   `run_f2_scan()` in the driver; the CSV does not record them and every `p_ok` is
#'   consistent with them.
#' 
#' Which statement of the chapter rests on which table (@tbl-bc-provenance):
#' 
#' | Statement | Rests on | Written by |
#' |---|---|---|
#' | Foreground and fixation sizes | `mabc_analytical_sizing.csv`, exact | reproduced live by `sizing_table()` |
#' | Recovery of the elite does not bind at $s = `r MB$s`$; gene loss; realised dosage | `mabc_uniform.csv`, `rec_drag`; cross-check: IBD of `rec_drag` at four genes in the paired table is `r fmt(min(dg4$ibd), 3)`--`r fmt(max(dg4$ibd), 3)` | predecessor; current driver |
#' | Certified size for four genes; `rec_bg` against `rec_drag` | `mabc_index_comparison.csv`, paired | current driver |
#' | Per-gene reading of the drag criterion; `rec_keep`; the $s = 0$ index comparison | live chunks of this chapter | this chapter |
#' | Drag by policy (@fig-bc-policies) | `mabc_uniform.csv`, `mabc_policies.png` | predecessor |
#' | Allocation under `rec_bg` (@fig-bc-alloc) | `mabc_allocation.csv` | predecessor |
#' | Allocation under `rec_drag` (@tbl-bc-recheck) | `mabc_allocation_recheck.csv`, paired | current driver |
#' | Fixation by selfing, simulation (@fig-bc-f2) | `mabc_bcnf2.csv`, checked against the exact binomial | predecessor |
#' 
#' : Statements of the chapter and the table each rests on. {#tbl-bc-provenance}
#' 
#' **Pointing it at your own programme.** Three things change and nothing else:
#' 
## -----------------------------------------------------------------------------
#| eval: false
# # 1. your map
# map <- build_map(my_chr_len_cM, spacing_cM = 5)
# 
# # 2. your targets -- same columns as maize_targets
# my_targets <- data.frame(gene = c("A", "B"), chr = c(1, 5),
#                          pos_cM = c(40, 110), label = c("A", "B"))
# tg <- target_indices(map, k = 2, targets = my_targets)
# 
# # 3. your criteria
# opt <- utils::modifyList(mabc_opt,
#                          list(n_bc = 4, drag_per_gene = 20, target_ibd = 0.95))

#' 
#' `s` -- how much of the genome your donor and your elite already share -- is the
#' parameter worth measuring rather than assuming. It scales the whole cost: at
#' $s = 0.7$ most of the donor genome that survives is free, at $s = 0$ none of it
#' is.
#' 
#' ## Assumptions, and what is not modelled {#sec-bc-assumptions}
#' 
#' These matter more than usual here: the sizes of this chapter are
#' conditional on the assumptions of this section and are not field budgets.
#' 
#' **No crossover interference (not modelled; the direction of its effect on the reported sizes is not established).**
#' Meiosis is Haldane (@eq-bc-haldane) [@haldane1919], so crossovers are independent between
#' intervals. Maize crossovers show positive interference: @falque2009 (full text
#' read) fit a two-pathway model in which most crossovers follow a gamma renewal
#' process with shape $4.2 < \nu < 6.2$ on most chromosomes and a minority do not
#' interfere. For a double recombinant in the two
#' `r MB$flank_cM` cM intervals flanking a target in one meiosis -- the event that
#' turns a long donor segment into a short one -- Haldane gives the product of the
#' two recombination fractions, $r_{`r MB$flank_cM`}^2 =$
#' `r fmt_sci(haldane_r(MB$flank_cM)^2)`, with $r_{`r MB$flank_cM`}$ the
#' recombination fraction of a `r MB$flank_cM` cM interval. Positive interference
#' makes a crossover in each of two adjacent short intervals rarer than that
#' product, so for that event the model over-produces tight recombinants. The
#' criterion this chapter reports is not that event, however: it is the drag pooled
#' over three meioses, in which one flank can be trimmed per generation, so a
#' population size quoted here is not shown to be a lower bound, and neither the
#' direction nor the size of the effect on the reported sizes was computed. The fix
#' is a
#' crossover-position sampler -- chiasmata as a stationary gamma renewal process
#' with shape $\nu$, plus a non-interfering fraction as in @falque2009 -- which
#' reduces to Haldane exactly at $\nu = 1$ and so is backward compatible.
#' 
#' **One value of each criterion.** The pooled drag ceiling (`r MB$drag_per_gene` cM
#' per gene on average, @sec-bc-criteria), the IBD target (`r MB$ibd_target`), the marker grid (`r mabc_opt$spacing_cM` cM)
#' and, except in @tbl-bc-s0 and @tbl-bc-s0-index, $s$ (`r MB$s`) were each run at one value. Every
#' statement of the form "this criterion binds" or "that one is satisfied" is
#' conditional on that set, and the sizes quoted for it are not transferred to
#' another set. The marker-resolution limits of the grid (cancelled double
#' crossovers within an interval, a drag floor of one cell) are stated in
#' the model section (@sec-bc-model); their direction for drag was not measured here.
#' No result here includes genotyping error or the marker density needed to bracket
#' a donor segment, and none gives a way of estimating $s$ from markers: the value
#' `r MB$s` is an assumption and not an estimate for any pair of lines.
#' 
#' **One plant advanced per generation.** A programme that advances several plants
#' per generation and crosses each to the recurrent parent is not modelled. Every
#' probability in this chapter is therefore a
#' **single-lineage** probability. For a programme that advances several plants the
#' success probability would differ, in a direction that depends on how the plant
#' budget is divided among lineages, which is not modelled, and every distribution
#' shown has had its lineage-level variance removed.
#' 
#' **Uniform recombination rate, no distortion, no genotyping error.** The local
#' meiotic recombination rate is far from uniform in maize. @rodgersmelnick2015
#' state that it varies over 1000-fold across the genome (their Abstract and
#' Significance statement, as background); what they measure is the breakpoints of
#' about 136000 recombination events in nested association mapping populations,
#' with hotspots at crossover rates from threefold to over 100-fold the uniform
#' expectation. A target in a cold region carries drag no feasible population will
#' trim, and the model assigns the same rate everywhere. Segregation distortion is
#' common in maize mapping populations, with gametophytic factors among the possible
#' causes [@lu2002] (read at abstract level, as in @sec-sizing); at a distorted
#' locus the foreground frequency is not $1/2$, so $q = (1/2)^k$ and
#' $q = (1/4)^k$ are not exact there, and no distortion is modelled in the sizing of
#' this chapter (the BC3F2 binomial was checked against a distortion-free
#' simulation only; @sec-sizing found, for one distorter configuration and as a mean
#' over locus sets, that its neutral closed form, @eq-sizing-n95, understated what
#' the simulated cross needed at $k = 5$). Map positions here are illustrative and not pinned to
#' a named consensus map, and map lengths estimated in intermated populations of
#' the B73 x Mo17 (IBM) type [@lee2002] are not to be used as they stand:
#' the abstract of @lee2002 reports "nearly a four-fold increase in the genetic map
#' distance" after five generations of intermating, relative to the non-intermated
#' population of the same cross, and SA3 of @sec-sizing leaves open which of its
#' junction-count baselines that corresponds to. @sec-sizing gives the junction
#' recursion but no procedure to rescale a map, and none is applied here.
#' 
#' **Triploid endosperm genetics is not modelled.** The illustrative targets are
#' endosperm genes. The endosperm is triploid, two maternal copies and one paternal.
#' Assuming the donor allele is completely recessive in the endosperm, a kernel
#' shows the phenotype only if all three copies are the donor allele: a backcross
#' ear pollinated by the recurrent parent carries one dominant paternal copy in
#' every kernel, so no kernel of a BC plant shows it, and the phenotype is read
#' only on a selfed ear (BC3F2 kernels), one generation after the genotype. This is
#' a deduction from Mendelian segregation under that assumption, not a cited
#' result; no source was checked for it, and partial dominance or dosage effects in
#' the endosperm would change it.
#' 
#' **The gene set is illustrative, not a breeding recommendation.** Whether all
#' four targets are worth stacking is a breeding decision outside this model;
#' dropping one turns the hard case ($k = 4$) into the comfortable one ($k = 3$).
#' `o2` alone gives opaque endosperm, not quality protein maize (QPM): QPM was
#' created by selecting multiple, unlinked `o2` modifier loci [@holding2008], which
#' are unmodelled here and change the problem class from "stack $k$ Mendelian
#' genes" to "stack $k$ genes plus a quantitative trait locus (QTL) background".
#' 
#' ::: {.callout-warning}
#' ## Select on the interval, not the point estimate
#' 
#' A size read off the first
#' grid point whose *point estimate* crosses 0.95 is subject to a winner's curse:
#' with few replicates per cell a success probability that is monotone in $N$ reads
#' as non-monotone through noise. The uniform scan shows it at four genes under
#' `rec_drag`:
#' `r fmt(u4$p_both[u4$N == 320], 3)` at $N = 320$ and
#' `r fmt(u4$p_both[u4$N == 400], 3)` at $N = 400$, on
#' `r u4$n_rep[u4$N == 400]` replicates each. Sizes are therefore selected on the
#' Clopper-Pearson lower bound. Clopper-Pearson intervals are drawn in
#' @fig-bc-index and @tbl-bc-recheck and the lower bound is tabulated in
#' @tbl-bc-index; @fig-bc-alloc gives a binomial standard error in its caption;
#' @tbl-bc-ibd, @fig-bc-policies and @fig-bc-f2 show point estimates only, as their
#' captions state.
#' :::
#' 
#' ::: {.callout-important}
#' ## Never type a number into the prose
#' 
#' Results in this chapter's prose and
#' captions are computed at render time from the cached tables or from package
#' functions; the only typed values are design inputs (the map spacing, the
#' schedules, $k$, $s$ and the criteria in `MB`) and the replicate counts of the
#' allocation scan and of the BC3F2 scan (`MB_alloc`, `MB_f2`), which their CSVs do
#' not record; both are checked against the CSVs for consistency, not derived from
#' them. @sec-bc-running states where
#' each table comes from.
#' :::
#' 
#' ## Where this connects {#sec-bc-connects}
#' 
#' @sec-sizing asked what a population has to be sized for (@tbl-sizing-saturation)
#' and gave a plants-needed figure for recovery of a homozygote at several loci;
#' this chapter sized one to discard donor genome everywhere except at $k$ loci. The two share their machinery -- the same ten-chromosome map and the same
#' Haldane meiosis, at different marker spacings (2 cM there, 5 cM here, with the
#' resolution limit stated in @sec-bc-assumptions) and the same distinction between
#' what is segregating and what is fixed -- and the lesson that dominates both:
#' **size for the objective that binds.** In @sec-sizing that meant that no size
#' is read off the diversity retained alone. Here it means that, at
#' $s = `r MB$s`$, background recovery is already satisfied at BC3 under `rec_drag`
#' and the plants go into linkage drag; at $s = 0$ (@tbl-bc-s0, @tbl-bc-s0-index)
#' the IBD criterion alone under `rec_drag` was not met at `r MB$P` at
#' `r min(s0$N)` to `r max(s0$N)` plants (upper limits below `r MB$P`, unpaired runs) and
#' was not certified at `r min(s0i$N)` to `r max(s0i$N)` plants (paired runs; point
#' estimates `r fmt(min(s0i$p_ibd[s0i$strategy == "rec_drag"]), 3)` to
#' `r fmt(max(s0i$p_ibd[s0i$strategy == "rec_drag"]), 3)`, the interval at
#' `r max(s0i$N)` plants containing `r MB$P`), while `rec_bg` met it in every row run and missed the drag
#' criterion at small $N$. Which criterion binds at $s = 0$ therefore depends on the
#' index in these runs, and the two criteria are not
#' separable because the drag segments are part of the donor dosage; the joint
#' criterion is the one to size for.
#' 
#' The converted lines this chapter produces are candidates for the set that the later chapters @sec-ocs and @sec-combinatorial
#' select from; they are not germplasm recycled within a heterotic pool
#' (A3), and whether they enter a pool is a breeding decision outside this chapter.
#' A conversion programme run for its own sake reduces diversity by
#' construction: it makes an elite line into a near-copy of itself. If several
#' conversions are run in parallel off the same recurrent parent, the resulting
#' lines are close to each other.
#' 
#' Up to here that is an assertion; item 5 of the Preface's chain of argument cites
#' @tbl-bc-conversion-cost, which is a derivation checked by simulation under the
#' generating model of this section, not a measurement on lines. It is cheap to derive, and the
#' size of it is the argument: a ratio of gene diversities, in expectation and over
#' replicate draws. No optimiser is run or bounded here, so the result bears on how
#' much gene diversity a set of conversions can contribute under that model, not on
#' what a selection rule could or could not recover from it. $\theta$ (group coancestry) and $GD = 1 - \theta$ (gene diversity) in
#' this section are $\theta_S$ and $GD_S$ of the set $S$ of eight lines of each
#' row. Eight BC3 conversions off one recurrent parent,
#' against eight unrelated elite lines, are put through the kernel of @sec-coancestry
#' (@tbl-bc-conversion-cost). The lines are inbred, coded 0/1 at biallelic markers
#' with allele frequency 1/2, drawn independently at each marker (no linkage; the
#' markers are neutral and no dominance enters $\theta$).
#' 
#' The donor is one line, common to the eight conversions, and the chapter's $s$ is
#' the fraction of markers at which donor and recurrent parent are identical *by
#' descent*: at such a marker the donor allele is the recurrent parent's, with
#' probability $s = `r MB$s`$ per marker; elsewhere the donor is an unrelated line,
#' which matches the recurrent parent only *by state*, at about half the markers
#' (allele frequency 1/2). The two kinds of identity are not the same, and the
#' state-matching of unrelated lines is the baseline on top of which $s$ acts, not
#' a substitute for it. A conversion carries the donor allele at a marker with
#' probability $D = (1/2)^{`r MB$n_bc + 1`}$, the expected donor dosage at BC3
#' without selection (the realised dosage of the programmes of the main body is
#' higher; see the second qualification of this section), and the recurrent-parent allele otherwise. Because $\theta$
#' is a mean of per-marker identities, its expectation depends only on these
#' per-marker probabilities; linkage would change its dispersion, not its
#' expectation. The case $s = 0$ (no sharing by descent) is computed beside it for
#' comparison.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-conversion-cost
D <- expected_donor(MB$n_bc)
m_c <- 2000; n_conv <- 8
# Group coancestry (diagonal included) of the conversions and of the first
# n_conv unrelated lines; set.seed immediately before the draw
conv_theta <- function(s, seed) {
  set.seed(seed)
  elite <- matrix(rbinom(40 * m_c, 1, 0.5), 40, m_c)   # unrelated elite lines
  rec   <- elite[1, ]                                   # one recurrent parent
  # donor: the recurrent parent's allele where shared by descent (prob. s),
  # an unrelated line's allele (elite[40, ]) elsewhere
  donor <- ifelse(rbinom(m_c, 1, s) == 1, rec, elite[40, ])
  conv  <- t(sapply(seq_len(n_conv), function(i)
    ifelse(rbinom(m_c, 1, D) == 1, donor, rec)))
  c(conv  = mean(molecular_coancestry(conv)),
    unrel = mean(molecular_coancestry(elite[seq_len(n_conv), ])))
}
th_s <- conv_theta(MB$s, 11); th_0 <- conv_theta(0, 11)
cost <- data.frame(
  panel = c(sprintf("8 BC3 conversions, one recurrent parent, s = %.2f", MB$s),
            "8 BC3 conversions, one recurrent parent, s = 0",
            "8 unrelated elite lines"),
  theta = c(th_s[["conv"]], th_0[["conv"]], th_s[["unrel"]]))
cost$GD <- 1 - cost$theta
stopifnot(th_s[["unrel"]] == th_0[["unrel"]])   # same elite draw in both calls

# Replicates: 200 seeds, ratio of gene diversities against its expectation
# 2 D (1 - D) (1 - s); a seed-free check of the claim of the text
rat <- function(s, seed) { th <- conv_theta(s, seed); unname((1 - th[1]) / (1 - th[2])) }
n_cc <- 200
rat_s <- vapply(seq_len(n_cc), function(i) rat(MB$s, i), numeric(1))
rat_0 <- vapply(seq_len(n_cc), function(i) rat(0, i), numeric(1))
exp_s <- 2 * D * (1 - D) * (1 - MB$s); exp_0 <- 2 * D * (1 - D)
Dr <- 1 - u4$rpg[u4$N >= 80]    # realised dosage under rec_drag, four genes, s = 0.60 (cached)
stopifnot(abs(mean(rat_s) - exp_s) < 4 * sd(rat_s) / sqrt(n_cc),
          abs(mean(rat_0) - exp_0) < 4 * sd(rat_0) / sqrt(n_cc))
knitr::kable(cost, row.names = FALSE, digits = 4,
  caption = sprintf("Group coancestry theta (diagonal included) and gene diversity GD = 1 - theta of eight BC%d conversions off one recurrent parent, at s = %.2f (donor and recurrent parent identical by descent at a proportion s of markers) and at s = 0, and of eight unrelated elite lines: one draw (set.seed(11)) of %d unlinked markers, inbred lines coded 0/1, donor allele with probability 1/2^%d per marker and per conversion, no selection. The unrelated panel is the same draw in both calls.", MB$n_bc, MB$s, m_c, MB$n_bc + 1))

#' 
#' At $s = `r MB$s`$ the converted panel carries
#' `r fmt(cost$GD[1] / cost$GD[3], 3)` times the gene diversity of the unrelated
#' one in this draw; at $s = 0$ it carries `r fmt(cost$GD[2] / cost$GD[3], 3)`. Over
#' `r n_cc` independent draws (seeds 1 to `r n_cc`) the ratio has mean
#' `r fmt(mean(rat_s), 3)` and standard deviation `r fmt(sd(rat_s), 3)` at
#' $s = `r MB$s`$, and mean `r fmt(mean(rat_0), 3)` (s.d. `r fmt(sd(rat_0), 3)`)
#' at $s = 0$. In expectation, two conversions differ at a marker only when exactly one
#' carries the donor allele and the donor differs from the recurrent parent there,
#' probability $2D(1-D)\,(1-s)\,\tfrac12$ with $D = (1/2)^{`r MB$n_bc + 1`}$
#' (the donor differs from the recurrent parent with probability $(1-s)/2$: not
#' shared by descent, and unequal by state), against $1/2$ for two unrelated lines,
#' so the off-diagonal ratio is $2D(1-D)(1-s) =
#' `r fmt(exp_s, 3)`$ at $s = `r MB$s`$ and $2D(1-D) = `r fmt(exp_0, 3)`$ at $s = 0$
#' (asserted against the replicate means in the chunk). The diagonal of
#' $\theta$ is 1 in both panels and scales both gene diversities by the same
#' factor, so this is also the expected ratio of the two. The inference is that, in
#' this model, a panel of conversions retains a small fraction of the gene diversity
#' of unrelated lines. Three qualifications bound it.
#' 
#' First, the dependence on $s$ comes from the comparator. The donor shares by
#' descent with the recurrent parent at $s$, whereas the eight unrelated lines share
#' nothing by descent with each other. A comparator panel whose lines shared by
#' descent at the same $s$ would have $(1-s)/2$ in the denominator of the
#' off-diagonal ratio as well, and the ratio would be $2D(1-D)$ at every $s$ (algebra,
#' not simulated). "Smaller the larger $s$" is therefore a property of the pairing
#' chosen and not a finding about conversions.
#' 
#' Second, $D = (1/2)^{`r MB$n_bc + 1`}$ is the unselected dosage. Under `rec_drag`
#' at four genes and $s = `r MB$s`$ the cached column `rpg` gives a realised dosage
#' $D = 1 - \text{rpg}$ of `r fmt(min(Dr), 3)` to `r fmt(max(Dr), 3)` over
#' $N = 80$ to $400$ plants per generation (the mean over replicates that kept the
#' targets), for which $2D(1-D)(1-s)$ is `r fmt(min(2 * Dr * (1 - Dr) * (1 - MB$s)), 3)` to
#' `r fmt(max(2 * Dr * (1 - Dr) * (1 - MB$s)), 3)` and $2D(1-D)$ is
#' `r fmt(min(2 * Dr * (1 - Dr)), 3)` to `r fmt(max(2 * Dr * (1 - Dr)), 3)`, both above
#' the unselected values (`r fmt(exp_s, 3)` and `r fmt(exp_0, 3)`). The inference "a small fraction" survives that
#' change; the figures quoted for the unselected case are lower than the programmes of
#' the main body give.
#' 
#' Third, the model puts no target loci into $\theta$. That conversion makes lines
#' nearly identical everywhere except at the target is the design of the generating
#' model, not something this calculation measured. The ratio is an expectation under
#' independent markers and a single donor, the replicate dispersion reported here is for that
#' model, linkage and selection on the background are not in it, and the unrelated
#' panel is drawn at allele frequency 1/2 with no sharing among its lines.
#' 
#' **What the ratio does not say about $\alpha$.** @sec-ocs (a later chapter) defines $\alpha$ for sets
#' of hybrids as the relative shortfall (@eq-catalogue-alpha)
#' $(GD_{ref} - GD_S)/GD_{ref}$ of the selected set's gene diversity against the mean
#' gene diversity of random subsets of the same size from the same candidate set
#' (@sec-baseline, later). The ratio of gene diversities of @tbl-bc-conversion-cost is line-level, for inbred lines with diagonal 1;
#' the step to hybrids, where the diagonal is not 1 and the within-pool and
#' between-pool terms enter (@sec-stages, later), was not computed. A line-level analogue
#' shows that conversions in a candidate set are not free under such a budget: the
#' reference holds conversions only in proportion to their share of the set, so a set
#' made of the conversions is charged almost the whole reference gene diversity,
#' while a set that avoids them is credited (@tbl-bc-alpha).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-bc-alpha
m_a <- 2000; n_unr <- 32; n_cv <- 8; n_a <- 8
n_sub <- 500; n_sets <- 100
alpha_draw <- function(seed) {
  set.seed(seed)
  el    <- matrix(rbinom((n_unr + 2) * m_a, 1, 0.5), n_unr + 2, m_a)
  rec   <- el[1, ]                                      # the recurrent parent
  donor <- ifelse(rbinom(m_a, 1, MB$s) == 1, rec, el[n_unr + 2, ])
  cv    <- t(sapply(seq_len(n_cv), function(i)
    ifelse(rbinom(m_a, 1, expected_donor(MB$n_bc)) == 1, donor, rec)))
  f   <- molecular_coancestry(rbind(el[2:(n_unr + 1), ], cv))
  gd  <- function(i) 1 - mean(f[i, i])
  ref <- mean(replicate(n_sub, gd(sample(n_unr + n_cv, n_a))))
  c(GD_ref = ref, conversions = (ref - gd(n_unr + seq_len(n_cv))) / ref,
    unrelated = (ref - gd(sample(n_unr, n_a))) / ref)
}
al <- t(vapply(seq_len(n_sets), alpha_draw, numeric(3)))
knitr::kable(data.frame(quantity = colnames(al), mean = colMeans(al),
                        sd = apply(al, 2, sd), row.names = NULL),
             digits = 3,
  caption = sprintf("Line-level analogue of alpha, (GD_ref - GD_S)/GD_ref with GD_S = 1 - theta_S (diagonal included) and GD_ref the mean GD over %d random subsets of %d lines of the candidate set, for a candidate set of %d unrelated elite lines and %d BC%d conversions off one further recurrent parent, s = %.2f, donor dosage %s, %d unlinked markers, the generating model of the conversion-cost table. Mean and s.d. over %d candidate sets (set.seed(i), i = 1 to %d, before each set). S = the %d conversions, or %d of the %d unrelated lines drawn at random. Exploratory: one model, one candidate-set size, lines and not hybrids; no selection algorithm is run.",
    n_sub, n_a, n_unr, n_cv, mabc_opt$n_bc, MB$s,
    format(expected_donor(mabc_opt$n_bc)), m_a, n_sets, n_sets, n_cv, n_a, n_unr))
stopifnot(mean(al[, "conversions"]) > 0.9, mean(al[, "unrelated"]) < 0.05)

#' 
#' The result is that the eight conversions have $\alpha$ = `r fmt(mean(al[, "conversions"]), 3)`
#' against `r fmt(mean(al[, "unrelated"]), 3)` for eight unrelated lines. The
#' inference is limited to this model: a budget on $\alpha$ charges a selection that
#' concentrates on near-copies and credits one that avoids them, so conversions are not free under the budget. Whether the same holds for hybrids, and
#' what an optimiser would do with such a candidate set, was not computed.
#' 
#' **Near-copies and `max_use` (untested).** $\theta$ separates a panel of conversions from a single line
#' entered eight times only by the small gene-diversity ratio of this section (eight copies of one line have
#' $GD = 0$ exactly), so the conversions should be recognised as near-copies when the
#' candidate set is built; this recommendation is not tested here. The per-line
#' usage cap `max_use` of the later chapters @sec-choosing and @sec-combinatorial (@sec-ocs has the
#' continuous `upper` cap, its analogue) caps how often a line is used, and capping the near-copies of one recurrent parent
#' *jointly* requires them to be identified as a group first; whether it handles
#' this was not run.
#' 
#' ::: {.callout-warning}
#' ## Do not enter a converted panel as independent lines
#' 
#' The failure mode is administrative, not statistical. Conversions arrive with
#' distinct line codes and distinct pedigree entries, so a pipeline that trusts the
#' codes will treat them as eight parents. The coancestry matrix will not, and
#' the argument for computing $\theta$ on markers rather than on pedigree
#' (@sec-hp-ibd, @sec-coancestry) is what protects against exactly this.
#' :::
