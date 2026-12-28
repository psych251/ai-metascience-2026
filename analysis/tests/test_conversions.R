# Checks on the conversion code and the extracted effects. Run: Rscript tests/test_conversions.R
suppressMessages({library(tidyverse); library(metafor); library(testthat)})
d <- dirname(dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)))))
source(file.path(d, "R/parse_stats.R")); source(file.path(d, "R/effect_row.R"))
set.seed(1)

test_that("a two-group row recovers d and its simulated SE", {
  sims <- replicate(4000, { a <- rnorm(50, .5); b <- rnorm(50); (mean(a) - mean(b)) / sqrt((var(a) + var(b)) / 2) * hedges_j(98) })
  r <- two_group_row("x", .5, 1, 50, 0, 1, 50)
  expect_equal(mean(sims), .5, tolerance = .03)
  expect_equal(r$d_se, sd(sims), tolerance = .05)
})
test_that("a paired row recovers d_z and its simulated SE", {
  sims <- replicate(4000, { x <- rnorm(40, .5); mean(x) / sd(x) * hedges_j(39) })
  r <- diff_row("x", { x <- rnorm(40); (x - mean(x)) / sd(x) + .5 })
  expect_equal(r$d, .5 * hedges_j(39), tolerance = 1e-6)
  expect_equal(r$d_se, sd(sims), tolerance = .06)
})
test_that("counts and logistic coefficients share one scale", {
  a <- effect_row("x", 200, "between", .2, .1, stat = "prop:60/100,40/100")
  m <- summary(glm(rep(c(1, 0, 1, 0), c(60, 40, 40, 60)) ~ rep(1:0, each = 100), family = binomial))$coefficients[2, ]
  b <- effect_row("x", 200, "between", m[[1]], m[[2]], logit = TRUE)
  expect_equal(a$d, b$d, tolerance = 1e-3); expect_equal(a$d_se, b$d_se, tolerance = 1e-3)
})
test_that("direction is carried by est", {
  expect_lt(two_group_row("x", 0, 1, 50, .5, 1, 50)$d, 0)
  expect_lt(diff_row("x", rnorm(30, -2))$d, 0)
})

files <- list.files(file.path(d, "data/extracted"), "^[a-z].*[0-9]{4}\\.csv$", full.names = TRUE)
fx <- map_dfr(files, read_csv, show_col_types = FALSE, col_types = cols(note = "c", stat = "c"))
test_that("every extracted project has three studies and a positive original", {
  expect_true(all(count(fx, project)$n == 3))
  expect_true(all(fx$d[fx$study == "original"] > 0))
  expect_true(all(sign(fx$est) == sign(fx$d)))
  expect_true(all(fx$d_se > 0))
})
test_that("our statistics match the students' unless the sample was changed on purpose", {
  x <- filter(fx, study != "original", !is.na(reported), n == reported_n)
  expect_lt(max(abs(x$check - x$reported)), 1e-6)
  changed <- filter(fx, !is.na(reported_n), n != reported_n)
  expect_setequal(paste(changed$project, changed$study), c("feng2024 phase2", "sarmien22026 phase1"))
})
