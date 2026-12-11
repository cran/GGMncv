# GGMncv 2.1.3

## Bug Fixes

- `ggmncv()` now computes the log determinant of the precision matrix with
  `determinant(logarithm = TRUE)` instead of `log(det())`. Before, the
  determinant could overflow to `Inf` for large or ill-conditioned
  precision matrices. Those models then got an information criterion of
  `-Inf` and could wrongly be chosen as the best model during tuning
  (#1).

## Other Changes

- Added a unit test suite with testthat (3rd edition), starting with
  regression tests for the information-criterion calculation.
- Fixed the CRAN link in the README.

# GGMncv 2.1.1

## Bug Fixes

- Updated `src/Makevars.in` to require C++14 (`CXX_STD = CXX14`) to comply with
  the minimum standard now enforced by RcppArmadillo. Fixes compilation errors
  on systems with recent versions of RcppArmadillo that require C++14 or later.
