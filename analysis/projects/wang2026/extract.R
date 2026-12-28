# Choosing the novel item whose category partner was unrewarded, against chance: minus the intercept
# of the multilevel logistic regression on unchosen-category trials (the original predicts OR < 1).
load_project <- function(p) load_report(p, patch = c("<- fit_phase\\(.*$" = "<- NULL"))
extract <- function(e) {
  row <- function(s, d, seed) {
    x <- droplevels(d$model_data[d$model_data$pair_type == "unchosen", ])
    m <- rstanarm::stan_glmer(p_ns ~ z_score_norm_drate_by_outcome + (1 | pid), x, binomial(), prior = rstanarm::normal(0, 2.5),
      prior_intercept = rstanarm::normal(0, 2.5), prior_covariance = rstanarm::decov(regularization = 1), chains = 4, cores = 4,
      iter = 4000, warmup = 2000, adapt_delta = .99, seed = seed, refresh = 0)
    b <- as.matrix(m)[, "(Intercept)"]; ci <- coda::HPDinterval(coda::mcmc(b), .95)[1, ]
    effect_row(s, length(unique(x$pid)), "within", -median(b), diff(ci)[[1]] / 3.92, logit = TRUE, check = exp(median(b)))
  }
  bind_rows(effect_row("original", 123, "within", -log(.69), (log(.91) - log(.52)) / 3.92, logit = TRUE),
            row("phase1", e$phase1, 11), row("phase2", e$phase2_primary, 12))
}
