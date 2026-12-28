# High-arousal positive affect, more-than-expected minus expected engagement, two-level path model.
# d = beta / SD of a three-level dummy, beta standardized by the outcome's total SD as in the paper.
load_project <- function(p) load_report(p, last = "analysis-functions")
extract <- function(e) {
  sd_x <- sqrt(1 / 3 * 2 / 3)
  e$path_stan <- rstan::stan_model(model_code = stan_chunk("stsiampkouskaya2021", "path_stan"))
  row <- function(s, file, start) {
    x <- in_report("stsiampkouskaya2021", e$read_phase(file, start))
    m <- e$fit_path_model(x); tau <- as.matrix(m$stanfit, pars = "tau")[, match("hap", e$em)]
    b <- m$draws$b_hap_more; beta <- b * sd_x / sqrt(m$draws$sdw_hap^2 + tau^2)
    n <- length(unique(x$id))
    effect_row(s, n, "within", median(b), sd(b), d = median(beta) / sd_x, d_se = sd(beta) / sd_x, check = median(beta))
  }
  k <- e$original_key_ci
  bind_rows(effect_row("original", 248, "within", 17.521, e$se_b_key, d = .257 / sd_x, d_se = (k$beta_high - k$beta_low) / 3.92 / sd_x,
                       note = "SE approximate: the paper reports no interval"),
            row("phase1", e$phase1_file, e$phase1_start), row("phase2", e$phase2_file, e$phase2_start))
}
