gic <- GGMncv:::gic_helper
n <- 500

test_that("stable log determinant agrees with det() on a small matrix", {
  R <- matrix(c(1, 0.3, 0.3, 1), nrow = 2)
  Theta <- solve(R)
  expected <- n * (sum(diag(R %*% Theta)) - log(det(Theta))) + log(n)

  expect_equal(gic(Theta, R, 1, n, 2, type = "bic"), expected)
})

test_that("nonpositive determinants keep the original log() semantics", {
  # A negative determinant has no valid log: log(-1) is NaN.
  expect_warning(
    score <- gic(diag(c(1, -1)), diag(2), 0, n, 2),
    "NaN"
  )
  expect_true(is.nan(score))

  # A zero determinant gives log(0) = -Inf, hence an infinite score.
  expect_identical(gic(diag(c(1, 0)), diag(2), 0, n, 2), Inf)
})

test_that("an overflowing determinant still yields a finite, correct score", {
  # This positive-definite precision has an overflowing determinant and
  # a worse BIC than the identity. The old code scored it as -Inf.
  blocks <- 120L
  rho <- 0.999
  p <- 2L * blocks
  R <- kronecker(diag(blocks), matrix(c(1, rho, rho, 1), nrow = 2))
  scale <- 10
  Theta <- scale * solve(R)
  expected_logdet <- p * log(scale) - blocks * log1p(-rho^2)
  expected <- n * (scale * p - expected_logdet) + blocks * log(n)

  score <- gic(Theta, R, blocks, n, p, type = "bic")
  identity_score <- gic(diag(p), R, 0, n, p, type = "bic")

  expect_true(is.infinite(det(Theta)))
  expect_true(is.finite(score))
  expect_equal(score, expected)
  expect_lt(identity_score, score)
})
