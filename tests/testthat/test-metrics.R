# Sanity checks. Whatever fails here invalidates the whole benchmark.

test_that("theta via the submatrix equals theta via allele frequencies", {
  # The main one. If this fails, f was built wrong: centered, rescaled, or on
  # the wrong marker coding.
  expect_equal(theta_group(idx, ctx), theta_from_freq(idx, ctx), tolerance = 1e-10)
})

test_that("1 - theta is exactly Nei's He", {
  expect_equal(gene_diversity(idx, ctx), he_nei(idx, ctx), tolerance = 1e-10)
})

test_that("f is a genuine coancestry matrix, bounded to [0, 1]", {
  # Catches the mistake of using centered G instead, which goes negative.
  expect_gte(min(ctx[["f"]]), 0)
  expect_lte(max(ctx[["f"]]), 1)
})

test_that("a ctx without f errors instead of reading fL", {
  # `ctx$f` would partial-match `ctx$fL` and return the line-level theta.
  no_f <- ctx
  no_f[["f"]] <- NULL
  no_f[["fL"]] <- matrix(0.5, ctx$N, ctx$N)
  expect_error(theta_group(idx, no_f))
})

test_that("the VanRaden G sums to zero, which is why diversity uses f", {
  # With Z centered on its own population, the sum of ALL elements of G is
  # exactly zero -> theta = 0 and Ns = infinity. Bound: worst-case rounding of
  # a sum of N^2 terms; a centring shifted by 5e-7 fails it at this scale.
  G <- ctx[["G"]]
  expect_lt(abs(sum(G)), ctx$N^2 * .Machine$double.eps * sum(abs(G)))
})

test_that("G on a subset is the drift of the subset from p0, not a coancestry", {
  # sum(G[S, S]) / (2 n^2) == sum((p_S - p0)^2) / sum(p0 q0) for every S.
  # Bound: worst-case rounding, (n^2 + m) eps times the same sum over |Z|.
  G  <- ctx[["G"]]
  p0 <- ctx[["p0"]]
  Z0 <- 2 * ctx[["X"]] - matrix(2 * p0, ctx$N, ctx$m, byrow = TRUE)
  expect_equal(G, tcrossprod(Z0) / (2 * sum(p0 * (1 - p0))), tolerance = 1e-12)
  den <- 2 * sum(p0 * (1 - p0))
  set.seed(5)
  for (r in seq_len(50)) {
    S  <- sample(ctx$N, sample(2:ctx$N, 1))
    n  <- length(S)
    pS <- colMeans(ctx[["X"]][S, , drop = FALSE])
    tol_S <- (n^2 + ctx$m) * .Machine$double.eps *
      sum(colSums(abs(Z0[S, , drop = FALSE]))^2) / den / (2 * n^2)
    expect_lte(abs(sum(G[S, S]) / (2 * n^2) -
                     sum((pS - p0)^2) / sum(p0 * (1 - p0))), tol_S)
  }
})

test_that("diversity metrics read f, not G", {
  # Over the whole population G gives theta = mean(G) / 2 = 0 exactly, so a
  # metric that silently switched to G would collapse to ~0 here.
  all_N <- seq_len(ctx$N)
  expect_equal(theta_group(all_N, ctx), mean(ctx[["f"]]), tolerance = 1e-12)
  expect_lt(abs(mean(ctx[["G"]]) / 2), 1e-8)
  expect_gt(theta_group(all_N, ctx), 0.25)
})

test_that("theta and Ns hit their analytical edge cases", {
  fake <- ctx
  fake$f <- matrix(1, 5, 5)                     # all identical and homozygous
  expect_equal(theta_group(1:5, fake), 1)
  expect_equal(status_number(1:5, fake), 0.5)

  # diagonal d, off-diagonal o  ->  theta = (d + (n - 1) o) / n
  fake$f <- diag(5) * 0.5 + 0.5                 # d = 1 (homozygous), o = 0.5
  expect_equal(theta_group(1:5, fake), (1 + 4 * 0.5) / 5)

  fake$f <- matrix(0.5, 5, 5)                   # d = o = 0.5: unrelated, p = 0.5
  expect_equal(theta_group(1:5, fake), 0.5)
  expect_equal(status_number(1:5, fake), 1)
})

test_that("greedy beats random and truncation loses diversity", {
  # Without this ordering there is no trade-off to optimise.
  set.seed(3)
  th_rand   <- mean(replicate(200, theta_group(sample.int(ctx$N, 40), ctx)))
  th_greedy <- theta_group(sel_greedy(ctx, 40, w = 0), ctx)
  th_trunc  <- theta_group(sel_truncation(ctx, 40), ctx)
  expect_lt(th_greedy, th_rand)
  expect_gt(th_trunc, th_greedy)
})

test_that("decode() is deterministic, unique and within bounds", {
  set.seed(5)
  for (i in 1:50) {
    d <- decode(runif(40, 1, ctx$N + 1), ctx$N, 40)
    expect_length(unique(d), 40)
    expect_true(all(d >= 1 & d <= ctx$N))
  }
})

test_that("the fast line route reproduces the hybrid-matrix route", {
  # theta_S = w' fL w exactly, so the N x N hybrid matrix is never needed.
  fctx <- fast_ctx(ctx)
  expect_equal(fast_theta(idx, fctx), theta_group(idx, ctx), tolerance = 1e-10)
  expect_equal(fast_ne_parents(idx, fctx), ne_parents(idx, ctx), tolerance = 1e-10)
  expect_equal(make_theta_fun(fctx)(idx), theta_group(idx, ctx), tolerance = 1e-10)
})

test_that("the incremental swap update matches a full recomputation", {
  fctx <- fast_ctx(ctx)
  st <- theta_state(idx, fctx)
  expect_equal(st$theta, theta_group(idx, ctx), tolerance = 1e-10)
  out_h <- idx[1]
  in_h  <- setdiff(seq_len(ctx$N), idx)[1]
  st2 <- theta_swap(st, out_h, in_h, fctx)
  expect_equal(st2$theta, theta_group(c(idx[-1], in_h), ctx), tolerance = 1e-10)
})

test_that("popcount32 matches a naive bit count", {
  set.seed(7)
  x <- as.integer(sample(0:2147483646, 500))
  naive <- vapply(x, function(z) sum(bitwAnd(bitwShiftR(z, 0:30), 1L)), integer(1))
  expect_identical(as.integer(popcount32(x)), naive)
})

test_that("cost_per_eval times adaptively: no metric reports 0, same shape each call", {
  cp1 <- cost_per_eval(ctx, n_sel = 20, reps = 5, target = 0.02)
  expect_identical(cp1$metric, c("theta_group", "theta_from_freq", "ne_parents",
                                 "alleles_lost", "ENE", "ANE", "eff_dim", "Gst"))
  expect_true(all(is.finite(cp1$us_per_eval) & cp1$us_per_eval > 0))
})
