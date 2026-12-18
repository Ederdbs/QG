#!/usr/bin/env Rscript
# Regenerate the cached artefacts the book reads from book/data and book/figs.
#
#   Rscript book/scripts/regenerate.R            # everything (hours)
#   Rscript book/scripts/regenerate.R f2size     # one target
#
# This is NEVER invoked by `quarto render`. The book reads the committed
# outputs; this script is how those outputs came to exist, and how to refresh
# them when the simulation configuration or a seed changes.
#
# Targets:
#   f2size       the F1->F4 sizing grid (two tables; its figures are drawn live)
#   benchmark    the metric benchmark: null, discriminatory power, frontier
#   identity     the line-collapse identity sweep
#   genpred      GBLUP/BayesA/BayesB accuracy sweep of Chapter 8b (+ the R2 = h2 refit)
#   genpred_founders  the same sweep over 20 founder draws (Ch 8b, ~5 min)
#   search       the advanced-selection benchmark of Chapter 10b
#   search_exact the outer-approximation oracle alone (slowest piece)
#   cycles       the recurrent-selection trajectories of Chapter 11b
#   limits       genic vs realised variance, with a no-selection control (Ch 11c)
#   mating       the phenotypic core of the mating-design sweep (Ch 4e)
#   mating_offsets  seed dependence of the paired circulant-offsets contrast (Ch 4e, ~8 min; by name only)
#   sparse       the phenotypic core of the sparse-testing study (Ch 4f)
#   joint        crosses x locations at a fixed plot budget (Ch 4g)
#   ocs_panel    how the truncation alpha moves with the marker panel, over 20
#                founder draws (Ch 9)
#   case_study   the Ch 12 frontier over 10 DE/null seeds, at the chapter's DE
#                budget and at the package default (~12 min)
#
# Not regenerated here, because they are not this project's output:
#   bibliography_animal.csv, bibliography_plant.csv  (literature screens)
#   plant_metric_usage.csv                           (external classification; not derivable from those)
#   mating_scenarios_summary.csv, mating_optimizer_frontier.csv,
#   mating_validation.csv, figs/mating_*.png
#                         (the external `sparsex` study: AlphaSimR founders,
#                          AI-REML, GBLUP, CDmean; Chapter 4e says so. The
#                          `mating` target below reproduces its phenotypic core.)
#   mating_core_findings.csv
#                         (a literature extraction: values from published
#                          papers, not study output; read by no chapter)
#   sparse_scenarios.csv, sparse_min_allocation.csv, sparse_contrasts.csv,
#   sparse_two_stage.csv, sparse_genomic_layer.csv, sparse_validation.csv
#                         (an external study: REML by `sommer`, AlphaSimR for
#                          the genomic layer, copied with the strategy labels
#                          translated; Chapter 4f says so. The `sparse` target
#                          below reproduces its phenotypic core.)
#   sparse_primary_studies.csv, sparse_literature_parameters.csv
#                         (compiled from the six primary papers)

suppressMessages(pkgload::load_all(quiet = TRUE))

# Run from the repository root.
root <- getwd()
if (!dir.exists(file.path(root, "book")))
  stop("run this from the repository root: Rscript book/scripts/regenerate.R")
data_dir <- file.path(root, "book", "data")
fig_dir  <- file.path(root, "book", "figs")
# Targets the book actually reads go to book/data and book/figs. Diagnostics
# that only confirm a result go to report/, which is gitignored -- the
# committed tree stays exactly what the book needs.
out_dir <- file.path(root, "report")
dir.create(data_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(fig_dir,  showWarnings = FALSE, recursive = TRUE)
dir.create(out_dir,  showWarnings = FALSE, recursive = TRUE)

targets <- commandArgs(trailingOnly = TRUE)
if (!length(targets)) targets <- c("f2size", "benchmark", "identity", "genpred", "genpred_founders", "search", "cycles", "limits", "mating", "sparse", "joint", "ocs_panel", "case_study")
want <- function(x) x %in% targets

# --- f2size: the population-sizing grid ---------------------------------------
if (want("f2size")) {
  message("f2size: running the full grid, this takes several minutes")
  E <- f2_run_experiment(f2_opt, verbose = TRUE)
  write.csv(E$res, file.path(data_dir, "f2_results.csv"), row.names = FALSE)
  write.csv(E$ml,  file.path(data_dir, "f2_multilocus.csv"), row.names = FALSE)

  # The figures for this target are drawn live in the chapter (Chapter 4), so
  # nothing is written to book/figs here -- only the two tables it reads.

  message("f2size: done")
}

# --- benchmark: the metric benchmark ------------------------------------------
if (want("benchmark")) {
  message("benchmark: null distribution and strategy comparison")
  ctx   <- simulate_data(sim_config)
  n_sel <- round(0.04 * ctx$N)
  null  <- null_distribution(ctx, n_sel)

  sels <- list(random = sel_random(ctx, n_sel),
               truncation = sel_truncation(ctx, n_sel),
               trunc_cap = sel_truncation_cap(ctx, n_sel),
               greedy_div = sel_greedy(ctx, n_sel, w = 0),
               greedy_w1 = sel_greedy(ctx, n_sel, w = 1))
  tab <- evaluate(sels, ctx, null$gd_ref)

  write.csv(cost_per_eval(ctx, n_sel), file.path(out_dir, "cost_per_eval_book.csv"),
            row.names = FALSE)
  write.csv(discriminatory_power(tab, null),
            file.path(out_dir, "discriminatory_power.csv"))
  plot_null(null, tab, file.path(fig_dir, "null.png"))
  plot_correlation(null, file.path(fig_dir, "metric_correlation.png"))
  message("benchmark: done")
}

# --- identity: the line-collapse sweep ----------------------------------------
if (want("identity")) {
  message("identity: sweeping fst x seed x n_sel")
  out <- list(); z <- 1L
  for (fst in c(0.05, 0.15, 0.35)) for (seed in 1:2) for (n_sel in c(20, 100)) {
    sim  <- simulate_pools(n_A = 25, n_B = 25, m = 1500, fst = fst, seed = seed)
    ctxp <- fast_ctx(ctx_from_pools(sim), GL = sim$GL, pack = TRUE)
    dev <- replicate(30, {
      s <- sample.int(ctxp$N, n_sel)
      st <- theta_state(s, ctxp)
      o  <- s[1]; i <- setdiff(seq_len(ctxp$N), s)[1]
      c(sub_vs_line = abs(theta_group(s, ctxp) - fast_theta(s, ctxp)),
        sub_vs_freq = abs(theta_group(s, ctxp) - theta_from_freq(s, ctxp)),
        pbar        = max(abs(fast_pbar(s, ctxp) - colMeans(ctxp$X[s, , drop = FALSE]))),
        He          = abs(fast_he_nei(s, ctxp) - he_nei(s, ctxp)),
        Neparents   = abs(fast_ne_parents(s, ctxp) - ne_parents(s, ctxp)),
        pools       = max(abs(fast_theta_pools(s, ctxp) - ref_theta_pools(s, ctxp))),
        swap        = abs(theta_swap(st, o, i, ctxp)$theta -
                            theta_group(c(s[-1], i), ctxp)),
        bitset      = abs(alleles_retained_fast(s, ctxp) -
                            alleles_retained(unique(as.vector(
                              ctxp$parents[s, ])), sim$GL)))
    })
    out[[z]] <- data.frame(fst = fst, seed = seed, n_sel = n_sel,
                           t(apply(dev, 1, max))); z <- z + 1L
  }
  write.csv(do.call(rbind, out),
            file.path(out_dir, "identity_sweep_book.csv"), row.names = FALSE)
  message("identity: done")
}

# --- genpred: GBLUP/BayesA/BayesB accuracy sweep -------------------------------
# Backs Chapter 8b. Compares prediction accuracy of hand-solved GBLUP against
# bWGR's BayesA/BayesB under two genetic architectures (polygenic, the book's
# own simulate_data() trait; oligogenic, effect mass concentrated on a few
# markers) crossed with two heritabilities, replicated over independent
# training/candidate splits. A separate, smaller sweep checks how a BayesB fit
# tuned to the wrong sparsity (pi far from the truth) degrades.
# genpred_world(): the population, both architectures and the two fitting
# helpers of Chapter 8b, for founder-draw seed `seed` (1 = the chapter's own).
genpred_world <- function(seed) {
  cfg <- utils::modifyList(sim_config, list(n_pool_A = 25, n_pool_B = 25, m = 2000, seed = seed))
  ctx <- simulate_data(cfg)
  N <- ctx$N; M <- ctx$X * 2; G <- ctx$G

  # Same line genotypes and hybrid marker matrix simulate_data() built
  # internally, reconstructed here only to attach a different, oligogenic set
  # of marker effects -- the hybrid population itself is identical.
  L <- simulate_lines(cfg)
  a_ids <- seq_len(cfg$n_pool_A); b_ids <- cfg$n_pool_A + seq_len(cfg$n_pool_B)
  ped <- expand.grid(a = a_ids, b = b_ids)
  vr  <- vanraden_G((L[ped$a, , drop = FALSE] + L[ped$b, , drop = FALSE]) / 2)
  set.seed(cfg$seed + 42)
  qtl <- sample.int(cfg$m, 3)
  Bq  <- rep(0, cfg$m); Bq[qtl] <- stats::rnorm(3)
  g_olig <- as.numeric(scale(vr$Z %*% Bq))
  g_poly <- ctx$traits[, 1]

  gblup_hand <- function(y, train, h2) {
    Gstar <- 0.95 * G + 0.05 * diag(N)
    n_t <- length(train)
    Z  <- matrix(0, n_t, N); Z[cbind(seq_len(n_t), train)] <- 1
    X1 <- matrix(1, n_t, 1); lambda <- (1 - h2) / h2
    Ginv <- solve(Gstar)
    LHS <- rbind(cbind(crossprod(X1), crossprod(X1, Z)),
                 cbind(crossprod(Z, X1), crossprod(Z) + Ginv * lambda))
    RHS <- rbind(crossprod(X1, y[train]), crossprod(Z, y[train]))
    solve(LHS, RHS)[-1]
  }

  # R2 is the prior R2 of the two Bayes fits (0.5 in the chapter's sweep).
  run_once <- function(g, h2, seed, train_frac = 0.6, pi = 0.95, R2 = 0.5) {
    set.seed(seed)
    e <- stats::rnorm(N, 0, sqrt((1 - h2) / h2))
    y <- g + e
    train <- sample.int(N, floor(train_frac * N)); cand <- setdiff(seq_len(N), train)
    fitA <- bWGR::BayesA(y[train], M[train, ], it = 1500, bi = 500, df = 5, R2 = R2)
    fitB <- bWGR::BayesB(y[train], M[train, ], it = 1500, bi = 500, pi = pi, df = 5, R2 = R2)
    u_hat <- gblup_hand(y, train, h2)
    data.frame(GBLUP  = stats::cor(u_hat[cand], g[cand]),
               BayesA = stats::cor(as.numeric(M[cand, ] %*% fitA$b), g[cand]),
               BayesB = stats::cor(as.numeric(M[cand, ] %*% fitB$b), g[cand]))
  }
  list(N = N, M = M, g_poly = g_poly, g_olig = g_olig, run_once = run_once)
}

if (want("genpred")) {
  message("genpred: GBLUP/BayesA/BayesB accuracy sweep")
  if (!requireNamespace("bWGR", quietly = TRUE))
    stop("genpred needs the bWGR package (book Suggests): install.packages('bWGR')")

  w <- genpred_world(1)
  N <- w$N; M <- w$M; g_olig <- w$g_olig; run_once <- w$run_once

  archs <- list(polygenic = w$g_poly, oligogenic = g_olig)
  grid  <- expand.grid(arch = names(archs), h2 = c(0.2, 0.5), rep = 1:15)
  acc <- do.call(rbind, lapply(seq_len(nrow(grid)), function(i) {
    r <- grid[i, ]
    cbind(r, run_once(archs[[r$arch]], r$h2, seed = 1000 + i))
  }))
  write.csv(acc, file.path(data_dir, "genomic_prediction_accuracy.csv"), row.names = FALSE)

  # The h2 = 0.2 cells again with the Bayes priors at R2 = h2 (the sweep above
  # fits them at R2 = 0.5 in every cell). Same row index i, so the same seed,
  # noise draw and split as row i of the sweep; GBLUP must reproduce exactly.
  m2 <- which(grid$h2 == 0.2)
  r2m <- do.call(rbind, lapply(m2, function(i) {
    r <- grid[i, ]
    cbind(r, run_once(archs[[r$arch]], r$h2, seed = 1000 + i, R2 = r$h2))
  }))
  stopifnot(isTRUE(all.equal(r2m$GBLUP, acc$GBLUP[m2], tolerance = 1e-12)))
  write.csv(r2m, file.path(data_dir, "genomic_prediction_r2match.csv"), row.names = FALSE)

  # BayesB tuned to the wrong sparsity: fixed architecture (oligogenic,
  # h2 = 0.5), pi swept from far too lenient to close to the true 3/2000.
  sens <- do.call(rbind, lapply(c(0.5, 0.9, 0.95, 0.99, 0.995), function(pi) {
    do.call(rbind, lapply(1:8, function(rep) {
      set.seed(2000 + rep)
      e <- stats::rnorm(N, 0, sqrt((1 - 0.5) / 0.5))
      y <- g_olig + e
      train <- sample.int(N, floor(0.6 * N)); cand <- setdiff(seq_len(N), train)
      fitB <- bWGR::BayesB(y[train], M[train, ], it = 1500, bi = 500, pi = pi, df = 5, R2 = 0.5)
      data.frame(pi = pi, rep = rep,
                 BayesB = stats::cor(as.numeric(M[cand, ] %*% fitB$b), g_olig[cand]))
    }))
  }))
  write.csv(sens, file.path(data_dir, "genomic_prediction_pi_sensitivity.csv"), row.names = FALSE)

  message("genpred: done")
}

# --- genpred_founders: the sweep of Chapter 8b replicated over founder draws ---
# Unit of replication = a draw of the 50 founder lines (and, for the oligogenic
# arm, of the three QTL and their effects): seeds 1..20, seed 1 being the
# chapter's own population. 3 random 60/40 splits per cell and founder; the
# chapter analyses the founder means, so the splits do not enter as replicates.
if (want("genpred_founders")) {
  message("genpred_founders: sweep over 20 founder draws (~5 min)")
  if (!requireNamespace("bWGR", quietly = TRUE))
    stop("genpred_founders needs the bWGR package (book Suggests)")
  fo <- do.call(rbind, lapply(1:20, function(fs) {
    w <- genpred_world(fs)
    archs <- list(polygenic = w$g_poly, oligogenic = w$g_olig)
    grid <- expand.grid(arch = names(archs), h2 = c(0.2, 0.5), split = 1:3)
    do.call(rbind, lapply(seq_len(nrow(grid)), function(i) {
      r <- grid[i, ]
      cbind(founder = fs, r, w$run_once(archs[[r$arch]], r$h2, seed = 5000 + 100 * fs + i))
    }))
  }))
  write.csv(fo, file.path(data_dir, "genomic_prediction_founders.csv"), row.names = FALSE)
  message("genpred_founders: done")
}


# --- search: the advanced-selection benchmark ---------------------------------
# Backs Chapter 10b. Two scales: the book's teaching scale, and the production
# scale the chapter is about (N = 10000 from 100 + 100 lines). The large scale
# forms a 0.745 GiB hybrid coancestry matrix, which is the wall the line route
# exists to remove -- so it is formed once, deliberately, to time the methods
# that need it, and dropped before the ones that do not.
if (want("search")) {
  message("search: advanced-selection benchmark, this takes a while")

  # Adaptive timing: repeat until the total exceeds `target` seconds, or the
  # measurement is quantised by the clock. At 200 repetitions of a 3 us call the
  # resolution IS the answer, which is how a route can appear to cost zero.
  bench_us <- function(f, target = 0.4) {
    r <- 50L
    repeat {
      t <- system.time(for (i in seq_len(r)) f())[["elapsed"]]
      if (t > target || r > 2e6) return(1e6 * t / r)
      r <- r * 4L
    }
  }

  bench_scale <- function(cfg, n_sel, seeds, iters, de_iter, tag, lines = NULL,
                          blam = 10^seq(-1, 3, length.out = 25),
                          biters = 4000, bdoub = 6L) {
    ctx  <- fast_ctx(simulate_data(cfg))
    null <- null_distribution(ctx, n_sel, B = 500, B_full = 50)
    gd   <- null$gd_ref
    am   <- 0.01
    # Roughly twice the mean usage of 2 n_sel / L. The package default of
    # ceiling(2 n_sel / L) + 1 leaves almost no freedom at production scale,
    # where the mean usage is already 2.
    cap <- ceiling(4 * n_sel / ctx$n_lines)
    # The certificate does not scale, and that is a finding rather than a
    # defect: the projected-gradient step is 1 / (2 lambda * max row sum of f)
    # and that row sum grows with N, so the iteration count needed to converge
    # grows too. ocs_bound() doubles until the value stops moving and warns if
    # it never does; where it does not converge the bound is recorded as
    # uncertified and every gap against it is NA, rather than quietly reported
    # as if it meant something.
    bnd <- withCallingHandlers(
      ocs_bound(ctx, n_sel, am, gd, lines = lines, lambdas = blam,
                iters = biters, max_doublings = bdoub),
      warning = function(w) invokeRestart("muffleWarning"))
    ok <- isTRUE(attr(bnd, "converged"))
    message(sprintf("  %s: N = %d, L = %d, n_sel = %d, cap = %d, bound = %.4f (%s, %d iters)",
                    tag, ctx$N, ctx$n_lines, n_sel, cap, as.numeric(bnd),
                    if (ok) "certified" else "NOT certified", attr(bnd, "iters")))

    row <- function(seed, method, s, secs, evals) data.frame(
      scale = tag, N = ctx$N, L = ctx$n_lines, n_sel = n_sel, cap = cap,
      seed = seed, method = method,
      index = mean_index(s, ctx), alpha = alpha_loss(s, ctx, gd),
      Ne_parents = ne_parents(s, ctx), max_line = max_line_use(s, ctx),
      secs = secs, evals = evals, bound = as.numeric(bnd), bound_certified = ok,
      gap_pct = if (ok) 100 * (as.numeric(bnd) - mean_index(s, ctx)) /
                        abs(as.numeric(bnd)) else NA_real_)
    timed <- function(expr) {
      t0 <- proc.time()[["elapsed"]]
      v <- force(expr)
      list(s = v, secs = proc.time()[["elapsed"]] - t0)
    }
    # The merit weight has to be swept finely: at these scales the useful range
    # sits below w = 0.01, and a coarse grid steps straight over it, which makes
    # greedy look far worse than it is.
    ws <- c(0, 10^seq(-5, 1, length.out = 19))
    best_feasible <- function(cand) {
      cand <- Filter(function(s) length(s) == n_sel, cand)
      a <- vapply(cand, alpha_loss, numeric(1), ctx = ctx, gd_ref = gd)
      ok <- a <= am
      if (any(ok)) cand[ok][[which.max(vapply(cand[ok], mean_index, numeric(1),
                                              ctx = ctx))]]
      else cand[[which.min(a)]]
    }

    out <- list()
    for (sd in seeds) {
      set.seed(sd)
      g <- timed(best_feasible(lapply(ws, function(w) sel_greedy(ctx, n_sel, w = w))))
      out[[length(out) + 1]] <- row(sd, "greedy", g$s, g$secs, length(ws) * n_sel)

      gc_ <- timed(best_feasible(lapply(ws, function(w)
        sel_greedy(ctx, n_sel, w = w, max_use = cap))))
      out[[length(out) + 1]] <- row(sd, "greedy_cap", gc_$s, gc_$secs,
                                    length(ws) * n_sel)

      for (m in c("hill", "anneal", "tempering")) {
        r <- timed(sel_local_search(ctx, n_sel, am, gd, mode = m, iters = iters,
                                    seed = sd))
        out[[length(out) + 1]] <- row(sd, m, r$s, r$secs, iters)
      }
      r <- timed(sel_local_search(ctx, n_sel, am, gd, mode = "tempering",
                                  iters = iters, max_use = cap, seed = sd))
      out[[length(out) + 1]] <- row(sd, "tempering_cap", r$s, r$secs, iters)

      # The encoding comparison, with and without the cap. The book's 5.7x
      # result was measured under four simultaneous restrictions, where the
      # line decoder satisfies the cap by construction; without a cap there is
      # nothing for it to satisfy, so both settings are reported.
      for (mu in list(NULL, cap)) {
        sfx <- if (is.null(mu)) "" else "_cap"
        d1 <- timed(suppressWarnings(
          sel_de(ctx, n_sel, am, gd, NP = 100, itermax = de_iter, max_use = mu)))
        out[[length(out) + 1]] <- row(sd, paste0("de_hybrid", sfx), d1$s, d1$secs,
                                      100 * de_iter)
        d2 <- timed(suppressWarnings(
          sel_de_fast(ctx, n_sel, gd, am, max_use = mu, NP = 100,
                      itermax = de_iter)))
        out[[length(out) + 1]] <- row(sd, paste0("de_lines", sfx), d2$s, d2$secs,
                                      100 * de_iter)
      }

      o <- timed(ocs_round(ctx, n_sel, am, gd, bound = bnd)$idx)
      out[[length(out) + 1]] <- row(sd, "ocs_round", o$s, o$secs, NA_integer_)
      o <- timed(ocs_round(ctx, n_sel, am, gd, max_use = cap, bound = bnd)$idx)
      out[[length(out) + 1]] <- row(sd, "ocs_round_cap", o$s, o$secs, NA_integer_)
    }
    list(res = do.call(rbind, out), ctx = ctx, null = null, bound = bnd, am = am)
  }

  gc()
  small <- bench_scale(modifyList(sim_config,
                                  list(n_pool_A = 25, n_pool_B = 25, m = 2000)),
                       n_sel = 60, seeds = 1:3, iters = 30000, de_iter = 300,
                       tag = "book")
  big <- bench_scale(modifyList(sim_config,
                                list(n_pool_A = 100, n_pool_B = 100, m = 5000)),
                     n_sel = 200, seeds = 1:3, iters = 30000, de_iter = 300,
                     tag = "production", lines = TRUE,
                     # a coarser, cheaper attempt: every lambda gives a valid
                     # bound, so this costs tightness, not validity -- and it is
                     # the convergence, not the grid, that fails at this scale
                     blam = 10^seq(-1, 3, length.out = 9),
                     biters = 4000, bdoub = 1L)
  bench <- rbind(small$res, big$res)
  big$ctx <- NULL; gc()
  write.csv(bench, file.path(data_dir, "search_benchmark.csv"), row.names = FALSE)

  # --- anytime curves, at book scale, at equal wall-clock ---------------------
  ctx <- small$ctx; gd <- small$null$gd_ref; am <- small$am; n_sel <- 60
  set.seed(1)
  tr <- lapply(c("hill", "anneal", "tempering"), function(m) {
    s <- sel_local_search(ctx, n_sel, am, gd, mode = m, iters = 60000,
                          seed = 1, trace = TRUE)
    d <- as.data.frame(attr(s, "trace")); d$method <- m; d
  })
  de_pts <- do.call(rbind, lapply(c(20, 50, 100, 200, 400, 800), function(it) {
    t0 <- proc.time()[["elapsed"]]
    s <- suppressWarnings(sel_de(ctx, n_sel, am, gd, NP = 100, itermax = it))
    data.frame(evals = 100 * it, secs = proc.time()[["elapsed"]] - t0,
               best = mean_index(s, ctx), method = "de_hybrid")
  }))
  anytime <- rbind(do.call(rbind, tr), de_pts)
  write.csv(anytime, file.path(data_dir, "search_anytime.csv"), row.names = FALSE)

  png(file.path(fig_dir, "search_anytime.png"), width = 1050, height = 680, res = 150)
  cols <- c(hill = "#2166ac", anneal = "#b2182b", tempering = "#1b7837",
            de_hybrid = "grey45")
  ok <- is.finite(anytime$secs) & anytime$secs > 0 & is.finite(anytime$best)
  yl <- range(c(anytime$best[ok], as.numeric(small$bound)))
  plot(range(anytime$secs[ok]), yl, type = "n", log = "x",
       xlab = "wall-clock seconds", ylab = "mean index (s.d.)")
  for (m in names(cols)) {
    d <- anytime[ok & anytime$method == m, ]
    d <- d[order(d$secs), ]
    lines(d$secs, cummax(d$best), col = cols[[m]], lwd = 2,
          type = if (m == "de_hybrid") "b" else "l",
          pch = if (m == "de_hybrid") 1 else NA)
  }
  abline(h = as.numeric(small$bound), lty = 2, col = "grey55")
  legend("bottomright", c(names(cols), "Lagrangian bound"),
         col = c(unlist(cols), "grey55"), lwd = c(2, 2, 2, 2, 1),
         lty = c(1, 1, 1, 1, 2), bty = "n", cex = 0.75)
  grid()
  dev.off()

  # --- what actually costs what ----------------------------------------------
  scal <- do.call(rbind, lapply(c(20, 40, 60, 80, 100), function(Lh) {
    cfg <- modifyList(sim_config, list(n_pool_A = Lh, n_pool_B = Lh, m = 1500))
    cx  <- fast_ctx(simulate_data(cfg))
    ns  <- max(20, round(0.02 * cx$N))
    nl  <- null_distribution(cx, ns, B = 100, B_full = 10)
    fh  <- make_fitness(cx, ns, 0.01, nl$gd_ref)
    ff  <- make_fitness_fast(cx, ns, nl$gd_ref, 0.01)
    ph  <- runif(ns, 1, cx$N + 1); pl <- runif(cx$n_lines)
    st  <- theta_state(seq_len(ns), cx)
    d <- data.frame(N = cx$N, L = cx$n_lines, n_sel = ns,
                    f_GB       = cx$N^2 * 8 / 2^30,
                    us_hybrid  = bench_us(function() fh(ph)),
                    us_lines   = bench_us(function() ff(pl)),
                    us_decode  = bench_us(function() decode_lines(pl, cx, ns)),
                    us_swap    = bench_us(function() theta_swap(st, ns + 1L, ns + 2L, cx)))
    rm(cx, fh, ff); gc()
    d
  }))
  # N = 22500 is where the benchmark of the metrics chapter refuses to form f at
  # all, so the hybrid route has no timing there by construction, not omission.
  scal <- rbind(scal, data.frame(N = 22500, L = 300, n_sel = 450,
                                 f_GB = 22500^2 * 8 / 2^30,
                                 us_hybrid = NA_real_, us_lines = NA_real_,
                                 us_decode = NA_real_, us_swap = NA_real_))
  write.csv(scal, file.path(data_dir, "search_scaling.csv"), row.names = FALSE)

  png(file.path(fig_dir, "search_scaling.png"), width = 1050, height = 680, res = 150)
  sc <- scal[is.finite(scal$us_hybrid), ]
  series <- list(us_hybrid = "#b2182b", us_lines = "#2166ac",
                 us_decode = "grey45", us_swap = "#1b7837")
  plot(range(sc$N), range(unlist(sc[names(series)])), type = "n", log = "xy",
       xlab = "number of candidate hybrids, N",
       ylab = "microseconds per objective evaluation")
  pchs <- c(19, 17, 4, 15)
  for (i in seq_along(series))
    lines(sc$N, sc[[names(series)[i]]], type = "b", pch = pchs[i],
          col = series[[i]], lwd = 2)
  legend("topleft",
         c("hybrid encoding, f submatrix", "line encoding, full fitness",
           "  of which: decode_lines (sorts N)", "incremental swap (no decode)"),
         col = unlist(series), pch = pchs, bty = "n", cex = 0.75)
  grid()
  dev.off()

  message("search: benchmark, scaling and anytime done")
}

# --- cycles: recurrent selection, Chapter 11b ---------------------------------
if (want("cycles")) {
  message("cycles: recurrent-selection trajectories, a few minutes")
  CY <- list(n_cycles = 15, seeds = 1:5, n_sel = 60, B = 200,
             budgets = c(Inf, 0.02, 0.005))
  lab <- function(a) if (is.finite(a)) sprintf("%.3f", a) else "unconstrained"

  traj <- do.call(rbind, lapply(CY$budgets, function(am)
    do.call(rbind, lapply(CY$seeds, function(s) {
      r <- run_cycles(n_cycles = CY$n_cycles, alpha_max = am, n_sel = CY$n_sel,
                      B_null = CY$B, seed = s)
      r$budget <- lab(am); r$seed <- s; r
    }))))
  write.csv(traj, file.path(data_dir, "cycles_trajectory.csv"), row.names = FALSE)

  # Where each budget overtakes the unconstrained run, per seed.
  cross <- do.call(rbind, lapply(setdiff(unique(traj$budget), "unconstrained"),
    function(b) do.call(rbind, lapply(CY$seeds, function(s) {
      a <- traj$index[traj$budget == b & traj$seed == s]
      u <- traj$index[traj$budget == "unconstrained" & traj$seed == s]
      k <- which(a > u)
      data.frame(budget = b, seed = s,
                 crossover = if (length(k)) min(k) - 1L else NA_integer_,
                 gain_at_5 = a[6] - u[6], gain_at_10 = a[11] - u[11],
                 gain_at_15 = a[16] - u[16])
    }))))
  write.csv(cross, file.path(data_dir, "cycles_crossover.csv"), row.names = FALSE)

  # The per-line usage cap, which only becomes measurable across cycles.
  mu <- do.call(rbind, lapply(list(NULL, 6L, 3L), function(cap)
    do.call(rbind, lapply(CY$seeds, function(s) {
      r <- run_cycles(n_cycles = CY$n_cycles, alpha_max = 0.02, n_sel = CY$n_sel,
                      B_null = CY$B, seed = s, max_use = cap)
      r$max_use <- if (is.null(cap)) "none" else as.character(cap); r$seed <- s; r
    }))))
  write.csv(mu, file.path(data_dir, "cycles_maxuse.csv"), row.names = FALSE)

  # Germplasm injection at cycle 8.
  inj <- do.call(rbind, lapply(CY$seeds, function(s)
    do.call(rbind, lapply(list(NULL, list(cycle = 8, n = 6)), function(iv) {
      r <- run_cycles(n_cycles = CY$n_cycles, alpha_max = 0.02, n_sel = CY$n_sel,
                      B_null = CY$B, seed = s, inject = iv)
      r$regime <- if (is.null(iv)) "closed" else "injected"; r$seed <- s; r
    }))))
  write.csv(inj, file.path(data_dir, "cycles_injection.csv"), row.names = FALSE)

  # The same trajectory with differential evolution as the selector: both
  # budgets, seed 1, 12 cycles. One seed and a stream that shifts with the
  # selector, so this does not confirm or refute the greedy trend (Chapter 11b
  # measures what it can and cannot show).
  de_sel <- function(ctx, n_sel, alpha_max, gd_ref, max_use)
    suppressWarnings(sel_de(ctx, n_sel, alpha_max, gd_ref, NP = 300,
                            itermax = 1000, max_use = max_use))
  dechk <- do.call(rbind, lapply(c(Inf, 0.02), function(am) {
    r <- run_cycles(n_cycles = 12, alpha_max = am, n_sel = CY$n_sel,
                    B_null = CY$B, seed = 1, selector = de_sel)
    r$budget <- lab(am); r$selector <- "de"; r
  }))
  greedy_ref <- traj[traj$seed == 1 & traj$cycle <= 12 &
                     traj$budget %in% c("unconstrained", "0.020"), ]
  greedy_ref$selector <- "greedy"
  write.csv(rbind(dechk, greedy_ref[, names(dechk)]),
            file.path(data_dir, "cycles_selector.csv"), row.names = FALSE)

  # --- figures ---------------------------------------------------------------
  cols <- c(unconstrained = "#b2182b", `0.020` = "#2166ac", `0.005` = "#1b7837")
  ag <- aggregate(cbind(index, GD, GD_BS, F_drift) ~ budget + cycle, traj, mean)

  png(file.path(fig_dir, "cycles_gain.png"), width = 1050, height = 680, res = 150)
  plot(range(ag$cycle), range(ag$index), type = "n",
       xlab = "cycle", ylab = "mean index of the selected hybrids (founding s.d.)")
  for (b in names(cols)) {
    d <- ag[ag$budget == b, ]
    lines(d$cycle, d$index, col = cols[[b]], lwd = 2, type = "b", pch = 19, cex = 0.6)
  }
  legend("topleft", names(cols), col = cols, lwd = 2, bty = "n", cex = 0.8,
         title = "diversity budget")
  grid()
  dev.off()

  png(file.path(fig_dir, "cycles_diversity.png"), width = 1050, height = 680, res = 150)
  op <- par(mfrow = c(1, 2), mar = c(4, 4, 2, 1))
  plot(range(ag$cycle), range(ag$GD), type = "n", xlab = "cycle",
       ylab = "gene diversity of the selection", main = "Total, GD_T")
  for (b in names(cols)) {
    d <- ag[ag$budget == b, ]; lines(d$cycle, d$GD, col = cols[[b]], lwd = 2)
  }
  grid()
  plot(range(ag$cycle), range(ag$F_drift), type = "n", xlab = "cycle",
       ylab = "F_drift against the frozen p0", main = "Drift from the founders")
  for (b in names(cols)) {
    d <- ag[ag$budget == b, ]; lines(d$cycle, d$F_drift, col = cols[[b]], lwd = 2)
  }
  legend("topleft", names(cols), col = cols, lwd = 2, bty = "n", cex = 0.75)
  grid()
  par(op)
  dev.off()

  message("cycles: wrote 5 CSVs and 2 figures")
}

# --- search_exact: the outer-approximation oracle -----------------------------
# Split out because it is the slowest piece and the one most likely to be re-run
# on its own. It rebuilds its own contexts so it does not depend on the
# benchmark target having run.
if (want("search") || want("search_exact")) {
  message("search_exact: outer-approximation oracle")
  ex <- list()
  set.seed(5)
  cfg <- modifyList(sim_config, list(n_pool_A = 6, n_pool_B = 6, m = 800))
  cx <- fast_ctx(simulate_data(cfg))
  nl <- null_distribution(cx, 8, B = 2000, B_full = 50)
  # Seed the oracle's incumbent with the heuristic under test. Without that the
  # incumbent is only the warm start, and a timed-out run reports a certified
  # interval far wider than what is actually known.
  for (am in c(0.005, 0.01, 0.02)) {
    t0 <- proc.time()[["elapsed"]]
    h <- sel_local_search(cx, 8, am, nl$gd_ref, mode = "tempering",
                          iters = 20000, seed = 1)
    e <- sel_exact(cx, 8, am, nl$gd_ref, start = h, time_limit = 120)
    ex[[length(ex) + 1]] <- data.frame(
      scale = "tiny", N = cx$N, n_sel = 8, alpha_max = am,
      heuristic = mean_index(h, cx),
      incumbent = e$incumbent, dual = e$dual_bound, status = e$status,
      cuts = e$n_cuts, secs = proc.time()[["elapsed"]] - t0,
      gap_pct = 100 * (e$dual_bound - mean_index(h, cx)) / abs(e$dual_bound))
  }
  ctx <- fast_ctx(simulate_data(modifyList(sim_config,
    list(n_pool_A = 25, n_pool_B = 25, m = 2000))))
  gd <- null_distribution(ctx, 60, B = 500, B_full = 50)$gd_ref
  for (am in c(0.005, 0.01)) {
    t0 <- proc.time()[["elapsed"]]
    h <- sel_local_search(ctx, 60, am, gd, mode = "anneal", iters = 60000,
                          seed = 1)
    e <- sel_exact(ctx, 60, am, gd, start = h, time_limit = 300)
    ex[[length(ex) + 1]] <- data.frame(
      scale = "book", N = ctx$N, n_sel = 60, alpha_max = am,
      heuristic = mean_index(h, ctx),
      incumbent = e$incumbent, dual = e$dual_bound, status = e$status,
      cuts = e$n_cuts, secs = proc.time()[["elapsed"]] - t0,
      gap_pct = 100 * (e$dual_bound - mean_index(h, ctx)) / abs(e$dual_bound))
  }
  write.csv(do.call(rbind, ex), file.path(data_dir, "search_exact_gap.csv"),
            row.names = FALSE)

  message("search_exact: done")
}

# --- limits: genic vs realised variance, with a no-selection control ----------
if (want("limits")) {
  message("limits: variance trajectories, unlinked arm")

  # The gap between realised and genic variance is NOT the Bulmer effect on its
  # own. A finite founder base leaves disequilibrium in the very first cycle,
  # before anything is selected: over the complete factorial it is the sampling
  # covariance among loci of the founder lines of each pool, (gap_A + gap_B) / 4
  # up to the n - 1 divisor (02b); no between-pool term enters. Only the
  # difference between a selected arm and an otherwise identical unselected one
  # isolates what selection did, which is why every regime below is run against
  # the same seeds and the random arm exists at all.
  LM <- list(n_cycles = 12, seeds = 1:8, n_sel = 60, B = 200)
  regimes <- list(
    random        = list(alpha_max = Inf,   selector = function(ctx, n_sel, alpha_max, gd_ref, max_use)
                                                         sel_random(ctx, n_sel)),
    unconstrained = list(alpha_max = Inf,   selector = NULL),
    constrained   = list(alpha_max = 0.02,  selector = NULL))

  var_traj <- do.call(rbind, lapply(names(regimes), function(rg) {
    r <- regimes[[rg]]
    do.call(rbind, lapply(LM$seeds, function(s) {
      out <- run_cycles(n_cycles = LM$n_cycles, alpha_max = r$alpha_max,
                        n_sel = LM$n_sel, selector = r$selector,
                        B_null = LM$B, seed = s)
      out$regime <- rg; out$seed <- s
      out$gap <- out$var_g - out$var_genic
      out
    }))
  }))
  write.csv(var_traj, file.path(data_dir, "limits_variance.csv"), row.names = FALSE)

  message("limits: linked arm via AlphaSimR")
  if (!requireNamespace("AlphaSimR", quietly = TRUE)) {
    message("limits: AlphaSimR not installed, skipping the linked arm")
  } else {
    # Same question with real meiosis behind it. genParam() reports varA (which
    # carries the disequilibrium) and genicVarA (which does not), so the linked
    # arm needs no variance code of its own.
    lk_cfg <- modifyList(rrs_config, list(n_cycles = 8))
    # The founders are generated ONCE per replicate and both arms branch off
    # that same result, so cycle 0 is common to the two arms of a replicate.
    # Each replicate draws its founders under its OWN seed, set immediately
    # before the draw: alphasimr_founder_pools() calls set.seed(cfg$seed), and
    # a constant cfg$seed made replicates 2-4 of the first version of this file
    # share founders (cycle 0 identical), so n_pairs counted pseudo-replicates.
    # Whether two calls to runMacs2() under one seed return the same founders
    # was not measured (04c compares one runMacs() pair per render and does not
    # call runMacs2()); under set.seed(1) the previous committed file gave
    # cycle-0 varA_A 0.4902 / 0.5504 and this one 1.2076 (an observation, not a
    # rate). The founders are not saved, so the committed file is treated as
    # cached and not as reproducible from this repository. After the founders
    # the two arms differ in the elite-line pick (sample() in the random arm),
    # so their streams diverge from the first cycle.
    linked <- do.call(rbind, lapply(1:4, function(s) {
      fp <- alphasimr_founder_pools(modifyList(lk_cfg, list(seed = s)))
      do.call(rbind, lapply(c(FALSE, TRUE), function(rnd) {
        set.seed(1000 + s)
        pA <- fp$pop_A; pB <- fp$pop_B; SP <- fp$SP
        rows <- vector("list", lk_cfg$n_cycles + 1L)
        for (t in 0:lk_cfg$n_cycles) {
          gA <- AlphaSimR::genParam(pA, simParam = SP)
          gB <- AlphaSimR::genParam(pB, simParam = SP)
          rows[[t + 1L]] <- data.frame(
            cycle = t, seed = s, regime = if (rnd) "random" else "selected",
            # genParam() returns trait-named values; as.numeric() strips the
            # names, which would otherwise overwrite the column names here.
            varA_A = as.numeric(gA$varA), genicVarA_A = as.numeric(gA$genicVarA),
            varA_B = as.numeric(gB$varA), genicVarA_B = as.numeric(gB$genicVarA),
            gv_A = as.numeric(AlphaSimR::meanG(pA)),
            gv_B = as.numeric(AlphaSimR::meanG(pB)))
          if (t == lk_cfg$n_cycles) break
          cy <- alphasimr_rrs_cycle(pA, pB, SP, lk_cfg, random_elite = rnd)
          pA <- cy$pop_A; pB <- cy$pop_B
        }
        do.call(rbind, rows)
      }))
    }))
    write.csv(linked, file.path(data_dir, "limits_linked.csv"), row.names = FALSE)
  }

  message("limits: done")
}

# --- mating: the phenotypic core of the mating-design sweep -------------------
if (want("mating")) {
  message("mating: tester vs sparse vs NC II, least squares vs BLUP")
  # The cached sweep (mating_scenarios_summary.csv) came from AlphaSimR founders
  # with REML-estimated components. This reruns its phenotypic core with the
  # package's i.i.d. model and the components treated as KNOWN, set to the true
  # factorial values the cached run reported, so the two can be compared
  # directly. The 200 x 200 scale and the plot budgets are the cached run's.
  n <- 200; s2A <- 8.185; s2B <- 7.158; s2S <- 2.899
  s2e <- (s2A + s2B + s2S) * (1 - 0.3) / 0.3          # plot h2 = 0.3
  # span = n - 1 is the external study's circulant generator (design_circulant doc)
  designs <- list(
    "tester k=1"        = function() design_tester(n, n, 1),
    "tester k=2"        = function() design_tester(n, n, 2),
    "tester k=4"        = function() design_tester(n, n, 4),
    "circulant c=2"     = function() design_circulant(n, n, 2, span = n - 1),
    "circulant c=3"     = function() design_circulant(n, n, 3, span = n - 1),
    "circulant c=5"     = function() design_circulant(n, n, 5, span = n - 1),
    "circulant c=10"    = function() design_circulant(n, n, 10, span = n - 1),
    "random sparse c=2" = function() design_random_sparse(n, n, 2),
    "random sparse c=5" = function() design_random_sparse(n, n, 5),
    "random sparse c=10"= function() design_random_sparse(n, n, 10),
    "NC II 10x10 sets"  = function() design_nc2(n, n, 10, 10))
  set.seed(4242)
  sweep <- do.call(rbind, lapply(c(1000, 2000, 3000), function(budget) {
    do.call(rbind, lapply(names(designs), function(nm) {
      do.call(rbind, lapply(seq_len(30), function(rep) {
        p <- designs[[nm]]()
        if (nrow(p) > budget) return(NULL)
        tr <- simulate_factorial(n, n, s2A, s2B, s2S)
        p <- simulate_cross_means(design_reps(p, budget), tr, s2e)
        do.call(rbind, lapply(c("ls", "blup"), function(m) {
          f <- fit_gca(p, n, n, s2A, s2B, s2S, s2e, m)
          data.frame(budget_plots = budget, scenario = nm, method = m, rep = rep,
                     n_crosses = nrow(p), n_plots = sum(p$reps),
                     acc = mean(c(cor(f$gA, tr$gA), cor(f$gB, tr$gB))))
        }))
      }))
    }))
  }))
  agg <- aggregate(acc ~ budget_plots + scenario + method + n_crosses, sweep,
                   function(x) c(mean = mean(x), se = sd(x) / sqrt(length(x))))
  agg <- do.call(data.frame, agg)
  names(agg) <- sub("^acc\\.", "acc_", names(agg))
  write.csv(agg, file.path(data_dir, "mating_core_sweep.csv"), row.names = FALSE)
  message("mating: done")
}

# --- mating_offsets: seed dependence of the paired offsets contrast (Ch 4e) ----
# The design of chunk `tbl-mating-offsets` (circulant c = 5 and 10, default offsets
# against the external study's, LS, 20 paired replicates, 2,000 plots, known
# components) repeated under seeds 1 to 12 and the chapter's own 77. About 8 min,
# serial. Not in the default target list: ask for it by name.
if (want("mating_offsets")) {
  message("mating_offsets: paired offsets contrast over seeds")
  val <- read.csv(file.path(data_dir, "mating_validation.csv")); v2 <- subset(val, grepl("^V2", check))
  vc  <- list(A = v2$observed[v2$quantity == "Var(gcaA)"], B = v2$observed[v2$quantity == "Var(gcaB)"],
              S = v2$observed[v2$quantity == "Var(sca)"])
  n <- 200; s2e <- (vc$A + vc$B + vc$S) * (1 - 0.3) / 0.3
  plans <- list(c5_n  = design_circulant(n, n, 5,  span = n),     c5_x  = design_circulant(n, n, 5,  span = n - 1),
                c10_n = design_circulant(n, n, 10, span = n),     c10_x = design_circulant(n, n, 10, span = n - 1))
  zpair <- function(d) mean(d) / (sd(d) / sqrt(length(d)))
  off_seeds <- do.call(rbind, lapply(c(1:12, 77), function(sd0) {
    set.seed(sd0)
    acc <- do.call(rbind, lapply(1:20, function(rp) {
      tr <- simulate_factorial(n, n, vc$A, vc$B, vc$S)
      sapply(plans, function(p0) {
        f <- fit_gca(simulate_cross_means(design_reps(p0, 2000), tr, s2e), n, n, vc$A, vc$B, vc$S, s2e, "ls")
        mean(c(cor(f$gA, tr$gA), cor(f$gB, tr$gB)))
      })
    }))
    d5 <- acc[, "c5_x"] - acc[, "c5_n"]; d10 <- acc[, "c10_x"] - acc[, "c10_n"]; dp <- (d5 + d10) / 2
    data.frame(seed = sd0, diff_c5 = mean(d5), z_c5 = zpair(d5), diff_c10 = mean(d10), z_c10 = zpair(d10),
               diff_pooled = mean(dp), z_pooled = zpair(dp))
  }))
  write.csv(off_seeds, file.path(data_dir, "mating_offsets_seeds.csv"), row.names = FALSE)
  message("mating_offsets: done")
}

# --- sparse: the phenotypic core of the sparse-testing study ------------------
if (want("sparse")) {
  message("sparse: spreading plots, allocation strategy, overlap x family size")
  # The cached study estimated components by REML on every replicate. Here they
  # are KNOWN, so this isolates what the allocation does from what estimating
  # the components costs. Scale and calibration are the cached run's: 20 x 20
  # hybrids, half-sib families of 4, 20% of hybrids never tested (CV1).
  nF <- 20; nM <- 20; nH <- nF * nM
  one_fit <- function(M, vc, Af, Am) {
    sim <- sparse_simulate(M, nF, nM, vc, Af, Am)
    fit <- sparse_blup(sim$pheno, nF, nM, ncol(M), vc, Af, Am)
    obs <- rowSums(M) > 0
    miss <- M == 0 & obs                                  # CV2 cells
    top <- function(x) rank(-x) <= 0.05 * nH
    cn <- sparse_connectivity(M, nF, nM)
    data.frame(n_plots = sum(M),
               acc_all = cor(fit$blup, sim$g_target),
               acc_cv1 = if (any(!obs)) cor(fit$blup[!obs], sim$g_target[!obs]) else NA,
               acc_cv2 = if (sum(miss) > 2) cor(fit$blup_loc[miss], sim$g_loc[miss]) else NA,
               b1 = unname(coef(lm(sim$g_target ~ fit$blup))[2]),
               coinc_t5 = mean(top(fit$blup)[top(sim$g_target)]),
               pev = mean(fit$pev),
               fem_cover = cn$fem_cover,
               conc_hmean = if (is.null(cn$conc_hmean)) NA else cn$conc_hmean)
  }
  mask <- function(M) { M[sample.int(nH, 0.2 * nH), ] <- 0L; M }
  Af <- relmat_halfsib(nF, 5); Am <- relmat_halfsib(nM, 5)
  set.seed(4040)
  # (a) Two plots per hybrid, spread over 2 to 10 locations; (b) one plot per
  # hybrid, random against parentage.
  grid <- rbind(
    data.frame(part = "spread", nLoc = 2, k = 2, strategy = "complete"),
    expand.grid(part = "spread", nLoc = c(4, 6, 10), k = 2,
                strategy = c("random", "parentage"), stringsAsFactors = FALSE),
    expand.grid(part = "k1", nLoc = c(4, 6, 10), k = 1,
                strategy = c("random", "parentage"), stringsAsFactors = FALSE))
  core <- do.call(rbind, lapply(c(0.2, 0.4), function(h2) {
    vc <- sparse_vc(h2)
    do.call(rbind, lapply(seq_len(nrow(grid)), function(g) {
      do.call(rbind, lapply(seq_len(30), function(rep) {
        M <- mask(sparse_alloc(nF, nM, grid$nLoc[g], grid$k[g], grid$strategy[g]))
        cbind(grid[g, ], h2_plot = h2, rep = rep, one_fit(M, vc, Af, Am))
      }))
    }))
  }))
  # (c) The overlap hypothesis of the chapter: a fixed training set of 80
  # hybrids per location over 4 locations, of which a fraction `overlap` is a
  # core common to all four. More overlap at a fixed size means fewer distinct
  # hybrids observed. Family size runs from unrelated lines (20 families of 1)
  # to 2 families of 10.
  vc <- sparse_vc(0.4)
  ov <- do.call(rbind, lapply(c(20, 5, 2), function(nfam) {
    A <- relmat_halfsib(nF, nfam)
    do.call(rbind, lapply(c(0, 0.25, 0.5, 0.75, 1), function(o) {
      do.call(rbind, lapply(seq_len(30), function(rep) {
        n_core <- round(o * 80); n_uniq <- 80 - n_core
        pick <- sample.int(nH, n_core + 4 * n_uniq)
        M <- matrix(0L, nH, 4)
        M[pick[seq_len(n_core)], ] <- 1L
        for (l in 1:4) M[pick[n_core + (l - 1) * n_uniq + seq_len(n_uniq)], l] <- 1L
        cbind(part = "overlap", family_size = nF / nfam, overlap = o,
              n_distinct = n_core + 4 * n_uniq, rep = rep, one_fit(M, vc, A, A))
      }))
    }))
  }))
  agg <- function(d, by) {
    vars <- c("acc_all", "acc_cv1", "acc_cv2", "b1", "coinc_t5", "pev",
              "fem_cover", "conc_hmean", "n_plots")
    out <- aggregate(d[vars], d[by], function(x) mean(x, na.rm = TRUE))
    se <- aggregate(d[c("acc_all", "acc_cv1")], d[by],
                    function(x) sd(x, na.rm = TRUE) / sqrt(sum(!is.na(x))))
    names(se)[-seq_along(by)] <- paste0(names(se)[-seq_along(by)], "_se")
    merge(out, se)
  }
  write.csv(rbind(
    cbind(agg(core, c("part", "nLoc", "k", "strategy", "h2_plot")),
          family_size = 4, overlap = NA, n_distinct = NA),
    cbind(agg(ov, c("part", "family_size", "overlap", "n_distinct")),
          nLoc = 4, k = NA, strategy = "overlap_core", h2_plot = 0.4)[
      , c("part", "nLoc", "k", "strategy", "h2_plot", "acc_all", "acc_cv1", "acc_cv2",
          "b1", "coinc_t5", "pev", "fem_cover", "conc_hmean", "n_plots", "acc_all_se",
          "acc_cv1_se", "family_size", "overlap", "n_distinct")]),
    file.path(data_dir, "sparse_core_sweep.csv"), row.names = FALSE)
  message("sparse: done")
}

# --- joint: which crosses, at which locations (Ch 4g) --------------------------
if (want("joint")) {
  message("joint: crossing plan x location allocation at 160 plots (paired)")
  # 20 x 20 pools in half-sib families of 4, 8 locations, components KNOWN.
  # Every configuration spends 160 plots (the tester design 152), so the rows
  # trade distinct crosses against locations per cross.
  #
  # Paired design. In each replicate one plan is drawn, "random" and
  # "coverage" allocate THAT plan, and all designs are simulated from the same
  # seed, so they share the true values -- sparse_simulate() draws every effect
  # before it looks at M. "optimised" is too slow to redo per replicate: per
  # cell one plan gets a coverage allocation ("start") and an exchange search
  # from it, 300 + 300 proposals with the PEV recorded at both points; those two
  # fixed designs are then simulated in every replicate with the same seed, so
  # optimised - start is paired as well.
  nF <- 20; nM <- 20; nLoc <- 8
  Af <- relmat_halfsib(nF, 5); Am <- relmat_halfsib(nM, 5)
  cfg <- data.frame(
    plan = c("circulant", "circulant", "circulant", "random", "random", "tester"),
    c = c(8, 4, 2, 8, 4, 2), k = c(1, 2, 4, 1, 2, 2), stringsAsFactors = FALSE)
  make_plan <- function(i) switch(cfg$plan[i],
    circulant = design_circulant(nF, nM, cfg$c[i]),
    random = design_random_sparse(nF, nM, cfg$c[i]),
    tester = design_tester(nF, nM, cfg$c[i]))
  vcs <- expand.grid(h2 = c(0.2, 0.4), sca = c("low", "high"), stringsAsFactors = FALSE)
  score <- function(M, vc, seed) {
    made <- rowSums(M) > 0
    set.seed(seed)
    sim <- sparse_simulate(M, nF, nM, vc, Af, Am)
    fit <- sparse_blup(sim$pheno, nF, nM, nLoc, vc, Af, Am)
    cn <- joint_connectivity(M, nF, nM)
    data.frame(n_crosses = sum(made), n_plots = sum(M),
               acc_all = cor(fit$blup, sim$g_target),
               acc_made = cor(fit$blup[made], sim$g_target[made]),
               acc_unmade = cor(fit$blup[!made], sim$g_target[!made]),
               pev_gca = joint_pev(M, nF, nM, vc, Af, Am),
               fem_cover = cn$fem_cover, male_cover = cn$male_cover,
               n_comp_cross = cn$n_comp_cross, n_comp_loc = cn$n_comp_loc)
  }
  set.seed(5050)
  opt_log <- list()
  res <- do.call(rbind, lapply(seq_len(nrow(vcs)), function(v) {
    vc <- sparse_vc(vcs$h2[v], vcs$sca[v])
    do.call(rbind, lapply(seq_len(nrow(cfg)), function(i) {
      p0 <- make_plan(i)
      M_start <- joint_alloc(p0, nF, nM, nLoc, cfg$k[i], "coverage")
      t0 <- Sys.time()
      M_300 <- joint_alloc(p0, nF, nM, nLoc, cfg$k[i], "optimised", vc, Af, Am,
                           n_iter = 300L, start = M_start)
      M_opt <- joint_alloc(p0, nF, nM, nLoc, cfg$k[i], "optimised", vc, Af, Am,
                           n_iter = 300L, start = M_300)
      sec <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
      opt_log[[length(opt_log) + 1]] <<- data.frame(cfg[i, ], h2_plot = vcs$h2[v],
        sca = vcs$sca[v], pev_start = joint_pev(M_start, nF, nM, vc, Af, Am),
        pev_300 = joint_pev(M_300, nF, nM, vc, Af, Am),
        pev_600 = joint_pev(M_opt, nF, nM, vc, Af, Am), sec_600 = sec)
      seeds <- sample.int(1e9, 30)
      do.call(rbind, lapply(seq_len(30), function(rep) {
        set.seed(seeds[rep])
        p <- make_plan(i)
        des <- list(random = joint_alloc(p, nF, nM, nLoc, cfg$k[i], "random"),
                    coverage = joint_alloc(p, nF, nM, nLoc, cfg$k[i], "coverage"),
                    start = M_start, optimised = M_opt)
        s2 <- sample.int(1e9, 1)
        do.call(rbind, lapply(names(des), function(s)
          data.frame(cfg[i, ], h2_plot = vcs$h2[v], sca = vcs$sca[v],
                     strategy = s, rep = rep, score(des[[s]], vc, s2))))
      }))
    }))
  }))
  saveRDS(list(res = res, opt = do.call(rbind, opt_log)),
          file.path(out_dir, "joint_raw.rds"))
  by <- c("plan", "c", "k", "h2_plot", "sca", "strategy")
  vars <- c("n_crosses", "n_plots", "acc_all", "acc_made", "acc_unmade",
            "pev_gca", "fem_cover", "male_cover", "n_comp_cross", "n_comp_loc")
  out <- aggregate(res[vars], res[by], mean)
  se <- aggregate(res[c("acc_all", "acc_made", "acc_unmade")], res[by],
                  function(x) sd(x) / sqrt(length(x)))
  names(se)[-seq_along(by)] <- paste0(names(se)[-seq_along(by)], "_se")
  write.csv(merge(out, se), file.path(data_dir, "joint_core_sweep.csv"),
            row.names = FALSE)
  # Paired contrasts: same plan, same true values, per replicate.
  key <- c("plan", "c", "k", "h2_plot", "sca", "rep")
  ctr <- do.call(rbind, lapply(list(c("coverage", "random"), c("optimised", "start")),
    function(ab) {
      a <- res[res$strategy == ab[1], ]; b <- res[res$strategy == ab[2], ]
      b <- b[match(do.call(paste, a[key]), do.call(paste, b[key])), ]
      do.call(rbind, lapply(c("acc_all", "acc_made", "acc_unmade"), function(m) {
        d <- cbind(a[key], diff = a[[m]] - b[[m]])
        g <- aggregate(diff ~ plan + c + k + h2_plot + sca, d,
                       function(x) c(mean = mean(x), se = sd(x) / sqrt(length(x))))
        data.frame(g[1:5], contrast = paste(ab, collapse = " - "), metric = m,
                   diff = g$diff[, "mean"], se = g$diff[, "se"])
      }))
    }))
  write.csv(ctr, file.path(data_dir, "joint_contrasts.csv"), row.names = FALSE)
  write.csv(do.call(rbind, opt_log), file.path(data_dir, "joint_optimiser.csv"),
            row.names = FALSE)
  message("joint: done")
}

# --- ocs_panel: the marker panel against the budget ceiling (Chapter 9) -------
# For each of 20 founder draws (simulation seed 1..20, teaching scale), rebuild
# f, the random-subset null and the truncation alpha under five panels (MAF
# filters, ascertainment in pool A) and under 6 random thinnings to each of
# 250, 500 and 1000 markers. The index (`ctx$traits`) is NOT rebuilt: only f
# follows the panel. The thinned subsets are drawn BEFORE any null_distribution()
# call, which reseeds. About half a minute (25.6 s measured on one core;
# machine- and scale-dependent).
if (want("ocs_panel")) {
  message("ocs_panel: 20 founder draws x 23 panels")
  n_sel <- 60
  cfg0 <- utils::modifyList(hybdiv::sim_config,
                            list(n_pool_A = 25, n_pool_B = 25, m = 2000))
  ceiling_for <- function(ctx, keep, B) {
    Xs <- ctx$X[, keep, drop = FALSE]
    ck <- build_ctx(X = Xs, f = molecular_coancestry(Xs), G = NULL,
                    traits = ctx$traits, ped = ctx$ped, n_lines = ctx$n_lines,
                    pool = ctx$pool, fL = NULL, cfg = ctx$cfg)
    nl <- null_distribution(ck, n_sel, B = B, B_full = 1)
    c(gd_ref = nl$gd_ref,
      alpha_trunc = alpha_loss(sel_truncation(ck, n_sel), ck, nl$gd_ref))
  }
  res <- do.call(rbind, lapply(1:20, function(s) {
    cfg <- utils::modifyList(cfg0, list(seed = s))
    ctx <- simulate_data(cfg)
    maf <- pmin(ctx$p0, 1 - ctx$p0)
    polyA <- colMeans(simulate_lines(cfg)[seq_len(cfg$n_pool_A), ] / 2)
    set.seed(100 + s)
    thin <- lapply(c(250, 500, 1000),
                   function(mm) lapply(1:6, function(i) sort(sample.int(ctx$m, mm))))
    row <- function(label, keep, draw, B) {
      v <- ceiling_for(ctx, keep, B)
      data.frame(seed = s, panel = label, draw = draw, markers = length(keep),
                 gd_ref = v[["gd_ref"]], alpha_trunc = v[["alpha_trunc"]])
    }
    panels <- c(lapply(c(0, 0.01, 0.05, 0.10), function(t)
                  row(sprintf("MAF >= %.2f", t), which(maf >= t), 1L, 250)),
                list(row("ascertained in pool A", which(polyA > 0 & polyA < 1), 1L, 250)),
                unlist(lapply(thin, function(sl) lapply(seq_along(sl), function(i)
                  row(sprintf("thinned to %d", length(sl[[i]])), sl[[i]], i, 200))),
                  recursive = FALSE))
    message("  seed ", s)
    do.call(rbind, panels)
  }))
  write.csv(res, file.path(data_dir, "ocs_panel_sweep.csv"), row.names = FALSE)
  message("ocs_panel: done")
}

# --- case_study: the Ch 12 frontier over DE/null seeds ---------------------------
# The chapter's own stage2_select() call (teaching scale, simulation seed 1,
# n_sel = 10 %, B_null = 500, B_full = 80), repeated over `seed` = 1..10 at the
# chapter's DE budget (NP 100, itermax 200) and at the package default (NP 300,
# itermax 2000). `seed` drives both the null and the DE, so the two budgets are
# paired by seed. `k` is the position in the automatic alpha grid: the requested
# alphas move with gd_ref, hence with the seed. Seed 1 at the chapter budget is
# the chapter's live run, and the chapter asserts that it matches.
if (want("case_study")) {
  message("case_study: 10 seeds x 2 DE budgets, about 12 minutes")
  cfg <- utils::modifyList(hybdiv::sim_config,
                           list(n_pool_A = 25, n_pool_B = 25, m = 2000, seed = 1))
  st1 <- stage1_simulate(cfg)
  n_sel <- round(0.10 * nrow(st1$X))
  budgets <- list(chapter = c(NP = 100, itermax = 200),
                  default = c(NP = 300, itermax = 2000))
  front <- list(); kept <- list()
  for (b in names(budgets)) for (s in 1:10) {
    r <- withCallingHandlers(
      stage2_select(X = st1$X, f = st1$f, hybrids = st1$hybrids, n_sel = n_sel,
                    fL = st1$fL, B_null = 500, B_full = 80,
                    NP = budgets[[b]][["NP"]], itermax = budgets[[b]][["itermax"]],
                    seed = s, verbose = FALSE),
      warning = function(w) if (grepl("'NP'", conditionMessage(w), fixed = TRUE))
        invokeRestart("muffleWarning"))
    m <- r$metrics
    keep <- grepl("^DE_", m$scenario) | m$scenario == "ref_truncation"
    front[[length(front) + 1]] <- data.frame(
      budget = b, NP = budgets[[b]][["NP"]], itermax = budgets[[b]][["itermax"]],
      seed = s, scenario = m$scenario[keep],
      k = ifelse(is.na(m$alpha_max[keep]), NA_integer_, seq_len(sum(keep))),
      alpha_max = m$alpha_max[keep], alpha = m$alpha[keep], index = m$index[keep],
      Ne_parents = m$Ne_parents[keep])
    de <- grep("^DE_", m$scenario, value = TRUE)
    all_de <- which(rowSums(r$selection[, de, drop = FALSE]) == length(de))
    kept[[length(kept) + 1]] <- data.frame(budget = rep(b, length(all_de)),
                                           seed = rep(s, length(all_de)),
                                           hybrid = r$selection$hybrid[all_de])
    message("  ", b, " seed ", s)
  }
  write.csv(do.call(rbind, front), file.path(data_dir, "case_study_frontier.csv"),
            row.names = FALSE)
  write.csv(do.call(rbind, kept), file.path(data_dir, "case_study_kept.csv"),
            row.names = FALSE)
  message("case_study: done")
}

message("regenerate: complete")
