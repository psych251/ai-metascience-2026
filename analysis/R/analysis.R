# Registered analyses. Input: one row per project from project_table().

# Effects in wide form: SMDs (d), standardized SEs, original-unit SEs, and Ns for each study.
project_table <- function(effects) {
  effects |>
    select(project, study, n, est, se, d, d_se) |>
    pivot_wider(names_from = study, values_from = c(n, est, se, d, d_se)) |>
    mutate(r1 = d_phase1 / d_original, r2 = d_phase2 / d_original, change = r2 - r1,
           change_se = sqrt(d_se_phase1^2 + d_se_phase2^2) / abs(d_original),
           gain_raw = log(se_phase2 / se_phase1) - log(sqrt(n_phase1 / n_phase2)),
           gain_std = log(d_se_phase2 / d_se_phase1) - log(sqrt(n_phase1 / n_phase2)))
}

mean_ci <- function(x) {
  x <- x[!is.na(x)]; t <- t.test(x)
  tibble(k = length(x), mean = mean(x), low = t$conf.int[1], high = t$conf.int[2])
}

# DerSimonian-Laird random-effects mean, so that noisy projects count for less. The sampling
# variance of the change in ratio treats the original effect as fixed.
weighted_ci <- function(y, se) {
  m <- metafor::rma(yi = y, sei = se, method = "DL")
  tibble(k = length(y), mean = as.numeric(m$beta), low = m$ci.lb, high = m$ci.ub)
}

# Bootstrapped proportion, as in Boyce et al. (2024).
boot_prop <- function(x, B = 10000) {
  x <- as.numeric(x[!is.na(x)]); q <- quantile(replicate(B, mean(sample(x, replace = TRUE))), c(.025, .975), names = FALSE)
  tibble(successes = sum(x), k = length(x), rate = mean(x), low = q[1], high = q[2])
}

ratio_results <- function(p, small = .2) {
  big <- filter(p, abs(d_original) >= small)
  bind_rows(
    mean_ci(p$change) |> mutate(Estimate = "Mean change (registered primary)"),
    weighted_ci(p$change, p$change_se) |> mutate(Estimate = "Weighted by precision"),
    tibble(k = nrow(p), mean = median(p$change), low = NA, high = NA) |> mutate(Estimate = "Median change"),
    mean_ci(big$change) |> mutate(Estimate = sprintf("Excluding originals with d < %.1f", small))
  ) |> relocate(Estimate)
}
